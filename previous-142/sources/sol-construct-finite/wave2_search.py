#!/usr/bin/env python3
"""Warm-start tabu and CaDiCaL searches for finite AP-free sets."""
import argparse
from collections import Counter
from functools import cache
from pathlib import Path
import random
import subprocess
import tempfile
import time

from verify_generate import HERE, Witness, progressions, read_table, verify

CADICAL = Path("/home/miste/.elan/toolchains/leanprover--lean4---v4.33.1/bin/cadical")
WORK = HERE / "wave2-work"
BANKS = {4: "r4-bounds.txt", 5: "frontier-bounds.txt", 6: "r6-bounds.txt"}
PROFILES = (
    (14, 14, 14, 14, 13), (15, 14, 14, 14, 12),
    (14, 15, 15, 14, 11), (13, 15, 15, 13, 13),
)


@cache
def edges(k, n):
    return tuple(tuple(range(a, a + k * d, d))
                 for d in range(1, (n - 1) // (k - 1) + 1)
                 for a in range(1, n - (k - 1) * d + 1))


def mask(sites):
    return sum(1 << (x - 1) for x in sites)


def points(bits):
    while bits:
        bit = bits & -bits
        yield bit.bit_length()
        bits ^= bit


def load_rows(path, with_conflicts=False):
    if not path.exists():
        return
    with path.open() as rows:
        for line in rows:
            n, count, *body = map(int, line.split())
            bad = body.pop(0) if with_conflicts else 0
            yield n, count, bad, tuple(body)


def base_rows(k):
    yield from load_rows(HERE / BANKS[k])
    if k == 5:
        for name in ("ascending", "descending"):
            yield from load_rows(HERE / f"{name}.txt")
        for name in ("targeted", "n119"):
            yield from load_rows(HERE / f"{name}.txt", True)
    else:
        yield from load_rows(HERE / f"r{k}.txt")


@cache
def through(k, n):
    result = [[] for _ in range(n + 1)]
    for edge in edges(k, n):
        bits = mask(edge)
        for x in edge:
            result[x].append(bits ^ (1 << (x - 1)))
    return result


def greedy(k, n, sites, rng):
    bits = mask(sites)
    missing = list(points(((1 << n) - 1) ^ bits))
    rng.shuffle(missing)
    for x in missing:
        if all(bits & edge != edge for edge in through(k, n)[x]):
            bits |= 1 << (x - 1)
    return tuple(points(bits))


def add_five_fibres(n, known):
    for omit in range(1, 6):
        yield tuple(sorted(r + 5 * (x - 1) for r in range(1, 6) if r != omit
                           for x in known[(n - r) // 5 + 1].sites))


def seed_bank(k, n, bank, rng, known):
    clean, near = set(), set()
    for width, _, bad, sites in bank:
        if bad and width != n:
            continue
        if abs(width - n) > 18:
            continue
        span = sites[-1]
        shift = n - span
        starts = {0, shift, shift // 2}
        if abs(shift) < 5:
            starts.update(range(min(shift, 0), max(shift, 0) + 1))
        for start in starts:
            for base in (sites, tuple(span + 1 - x for x in reversed(sites))):
                clipped = tuple(x + start for x in base if 1 <= x + start <= n)
                (near if bad else clean).add(clipped)
    if k == 5:
        clean.update(add_five_fibres(n, known))
    # Evaluate extensions only on the strongest templates and keep distinct starts.
    clean = sorted(clean, key=lambda row: (-len(row), row))
    best = set(clean[:32])
    for sites in clean[:60] + [()] * 4:
        best.add(greedy(k, n, sites, rng))
    return sorted(best, key=lambda row: (-len(row), row)), sorted(
        near, key=lambda row: (len(progressions(row, k)), -len(row), row))


class CNF:
    def __init__(self, n):
        self.variables = n
        self.clauses = []

    def at_most(self, literals, limit):
        if limit < 0:
            self.clauses.append(())
            return
        if limit >= len(literals):
            return
        if limit == 0:
            self.clauses.extend((-x,) for x in literals)
            return
        # Truncated forward totalizer. Each output is forced once enough inputs hold.
        def merge(left, right):
            count = min(len(left) + len(right), limit + 1)
            output = list(range(self.variables + 1, self.variables + count + 1))
            self.variables += count
            self.clauses.extend((-x, output[i]) for i, x in enumerate(left))
            self.clauses.extend((-x, output[i]) for i, x in enumerate(right))
            for i, x in enumerate(left, 1):
                for j, y in enumerate(right[:count - i], 1):
                    self.clauses.append((-x, -y, output[i + j - 1]))
            return output

        forest = [[x] for x in literals]
        while len(forest) > 1:
            groups = [merge(a, b) for a, b in zip(forest[::2], forest[1::2])]
            if len(forest) % 2:
                groups.append(forest[-1])
            forest = groups
        self.clauses.append((-forest[0][limit],))

    def solve(self, pool, work, rng, conflicts, cadical):
        path = work / "neighbor.cnf"
        with path.open("w") as file:
            print("p cnf", self.variables, len(self.clauses), file=file)
            for clause in self.clauses:
                print(*clause, 0, file=file)
        output = subprocess.run(
            [str(cadical.resolve()), "-q", "--sat", f"--seed={rng.randrange(1 << 31)}",
             "-c", str(conflicts), str(path)],
            capture_output=True, text=True, cwd=work, timeout=10,
        )
        if output.returncode == 10:
            on = {int(x) for line in output.stdout.splitlines() if line.startswith("v ")
                  for x in line.split()[1:] if int(x) > 0}
            return {x for x in pool if x in on}, "SAT"
        if output.returncode in (0, 20):
            return None, "UNSAT" if output.returncode == 20 else "UNKNOWN"
        raise RuntimeError(output.stderr or output.stdout)


def neighborhood(k, n, target, base, attempt, rng, work, cadical, profile=None,
                 exact=None):
    selected = set(base)
    off = set(range(1, n + 1)) - selected
    pressure = Counter()
    probes = set(rng.sample(sorted(off), min(12, len(off))))
    for edge in edges(k, n):
        missing = off.intersection(edge)
        if len(missing) <= 1 and (not missing or probes & missing):
            for x in edge:
                if x in selected:
                    pressure[x] += 16 if not missing else 2
    pivot = rng.randrange(1, n + 1)
    shape = attempt % 5
    order = sorted(selected, key=lambda x: (
        rng.random() * 18 - 0.6 * abs(x - pivot) if shape == 0 else
        rng.random() * 20 + (pressure[x] if shape != 1 else 0)
    ), reverse=True)
    width = (10, 15, 21, 28, 35, 45, 56)[(attempt // 5) % 7]
    distance = None
    if exact and attempt % 7 == 6 and len(selected) >= target - 1:
        distance = (3, 4, 5, 6, 7, 9, 11)[(attempt // 7) % 7]
    fixed = set(order[width:]) if distance is None else set()
    # A true 69-set in [1,117] contains these four endpoints since r_5(115)=67.
    if k == 5 and n == 117 and target == 69 and shape != 1:
        fixed.update((1, 2, 116, 117))
    if profile:
        for r, bound in enumerate(profile):
            surplus = [x for x in order[width:] if x % 5 == r][bound:]
            fixed.difference_update(x for x in surplus if x not in {1, 2, 116, 117})
    banned = set()
    for edge in edges(k, n):
        rest = set(edge) - fixed
        if not rest:
            return None, "FIXED"
        if len(rest) == 1:
            banned.update(rest)
    pool = set(range(1, n + 1)) - fixed - banned
    needed = target - len(fixed)
    if needed < 0 or needed > len(pool):
        return None, "CAPACITY"
    cnf = CNF(n)
    clauses = {tuple(-x for x in edge if x not in fixed)
               for edge in edges(k, n) if banned.isdisjoint(edge)}
    cnf.clauses.extend(sorted(clauses))
    if profile:
        for r, bound in enumerate(profile):
            group = sorted(x for x in pool if x % 5 == r)
            need = bound - sum(x % 5 == r for x in fixed)
            if not 0 <= need <= len(group):
                return None, "PROFILE"
            cnf.at_most(group, need)
            cnf.at_most([-x for x in group], len(group) - need)
    else:
        cnf.at_most([-x for x in sorted(pool)], len(pool) - needed)
    if distance is not None:
        if len(selected & banned) > distance:
            return None, "DISTANCE"
        cnf.at_most([-x for x in sorted(selected & pool)], distance - len(selected & banned))
    if exact:
        for span in (109, 113, 115):
            for start in range(1, n - span + 2):
                count = sum(start <= x < start + span for x in fixed)
                cnf.at_most([x for x in sorted(pool) if start <= x < start + span],
                            exact[span].size - count)
        if profile is None:
            for r in range(1, 6):
                count = sum(x % 5 == r % 5 for x in fixed)
                cnf.at_most([x for x in sorted(pool) if x % 5 == r % 5],
                            exact[(n - r) // 5 + 1].size - count)
    assignment, status = cnf.solve(pool, work, rng, (1000, 3500, 12000)[attempt % 3], cadical)
    if assignment is None:
        return None, status
    answer = tuple(sorted(fixed | assignment))
    if profile:
        if tuple(sum(x % 5 == r for x in answer) for r in range(5)) != profile:
            raise ValueError("wrong CaDiCaL residue profile")
    verify(Witness(n, answer), k, size=len(answer))
    if len(answer) < target:
        raise ValueError("wrong CaDiCaL cardinality")
    return answer, status


def search(args):
    rng = random.Random(args.seed)
    known = read_table() if args.k == 5 else None
    bank = list(base_rows(args.k))
    for path in args.seeds:
        bank.extend(load_rows(path, True))
    for path in args.resume:
        bank.extend(load_rows(path))
    stop = time.monotonic() + args.seconds
    work_root = WORK / args.output.stem
    work_root.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=work_root) as temporary, args.output.open("a", buffering=1) as out:
        work = Path(temporary)
        for n in args.widths:
            if time.monotonic() >= stop:
                break
            best, near = seed_bank(args.k, n, bank, rng, known)
            size = len(best[0])
            if not args.target or size >= args.target:
                print(n, size, *best[0], file=out)
            target = args.target or size + 1
            attempts = Counter()
            for round_no in range(args.rounds):
                if time.monotonic() >= stop or (args.target and size >= args.target):
                    break
                if args.tabu and round_no == args.rounds // 2:
                    input_path, output_path = work / "seed.txt", work / "tabu.txt"
                    with input_path.open("w") as file:
                        for sites in near[:10] + best[:48]:
                            print(*sites, file=file)
                    if output_path.exists():
                        output_path.unlink()
                    command = [str(args.tabu.resolve()), str(n), str(target), str(args.tabu_seconds), "1",
                               str(rng.randrange(1 << 31)), str(output_path), str(args.k),
                               str(input_path)]
                    if args.profile:
                        command.extend(map(str, args.profile))
                    subprocess.run(command, cwd=HERE, check=True, stdout=subprocess.DEVNULL)
                    for _, _, bad, sites in load_rows(output_path, True):
                        if bad:
                            near.append(sites)
                        elif len(sites) > size:
                            best.insert(0, sites)
                            bank.append((n, len(sites), 0, sites))
                            size = len(sites)
                            print(n, size, *sites, file=out)
                            if not args.target:
                                target = size + 1
                start = rng.choice((near[:12] + best[:12]) if near else best[:18])
                profile = args.profile
                if args.k == 5 and n == 117 and target == 69 and profile is None and round_no % 5:
                    profile = PROFILES[round_no % len(PROFILES)]
                try:
                    result, status = neighborhood(args.k, n, target, start, round_no,
                                                  rng, work, args.cadical, profile,
                                                  known if args.target and n <= 119 else None)
                except subprocess.TimeoutExpired:
                    result, status = None, "TIMEOUT"
                attempts[status] += 1
                if result and len(result) > size:
                    if not profile:
                        result = greedy(args.k, n, result, rng)
                    size = len(result)
                    best.insert(0, result)
                    bank.append((n, size, 0, result))
                    print(n, size, *result, file=out)
                    if not args.target:
                        target = size + 1
            bank.append((n, size, 0, best[0]))
            print(f"k={args.k} N={n} best={size} SAT neighborhoods {dict(attempts)}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("k", type=int, choices=(4, 5, 6))
    parser.add_argument("widths", type=int, nargs="+")
    parser.add_argument("--target", type=int)
    parser.add_argument("--profile", nargs=5, type=int)
    parser.add_argument("--rounds", type=int, default=30)
    parser.add_argument("--seconds", type=int, default=300)
    parser.add_argument("--seed", type=int, default=142)
    parser.add_argument("--seeds", type=Path, action="append", default=[])
    parser.add_argument("--resume", type=Path, action="append", default=[])
    parser.add_argument("--tabu", type=Path)
    parser.add_argument("--tabu-seconds", type=int, default=1)
    parser.add_argument("--cadical", type=Path, default=CADICAL)
    parser.add_argument("--output", type=Path, required=True)
    options = parser.parse_args()
    if options.profile:
        options.profile = tuple(options.profile)
        if options.k != 5 or any(bound < 0 for bound in options.profile) or sum(options.profile) != options.target:
            parser.error("the residue profile must be nonnegative and sum to the 5-AP target")
    if any(not options.k <= n <= 255 for n in options.widths):
        parser.error("search widths must be between k and 255")
    if options.target and any(not 1 <= options.target <= n for n in options.widths):
        parser.error("target must fit each search width")
    if options.rounds < 1 or options.seconds < 1 or options.tabu_seconds < 1:
        parser.error("time and round limits must be positive")
    search(options)
