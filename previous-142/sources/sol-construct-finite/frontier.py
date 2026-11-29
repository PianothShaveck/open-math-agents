#!/usr/bin/env python3
"""Construct finite AP-free witnesses with warm starts and exact neighborhood repair."""
import argparse
from collections import Counter
from pathlib import Path
import random
import re
import time

from ortools.sat.python import cp_model

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent
FIVE_SEEDS = (
    "witness116.txt", "sym117-68.txt", "local118-69.txt", "local119-69.txt",
    "local120-70.txt", "lower123.txt",
)


def points(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def mask_of(values):
    mask = 0
    for x in values:
        mask |= 1 << x
    return mask


def bit_conflicts(mask, n, k):
    result = 0
    for d in range(1, (n - 1) // (k - 1) + 1):
        starts = mask
        for i in range(1, k):
            starts &= mask >> (i * d)
        result += starts.bit_count()
    return result


def seed_data():
    result = {}
    for line in (PARENT / "published-witnesses.txt").read_text().splitlines():
        match = re.fullmatch(r"a\((\d+)\)=(\d+) from \{([^}]+)\}", line)
        if match:
            n, k, text = match.groups()
            mask = mask_of(int(x) - 1 for x in re.findall(r"\d+", text))
            if mask.bit_count() == int(k) and mask.bit_length() <= int(n):
                if not bit_conflicts(mask, int(n), 5):
                    result[int(n)] = mask
    for filename in FIVE_SEEDS:
        mask = mask_of(int(x) - 1 for x in (PARENT / filename).read_text().split())
        assert not bit_conflicts(mask, mask.bit_length(), 5), filename
        result[mask.bit_length()] = mask
    return result


def constructions(k, largest):
    # Integer digit products. The base exceeds twice the span of a lower digit.
    one_digit = (1 << (k - 1)) - 1
    sizes = [k - 1, 2 * k - 3, 2 * k - 1, 3 * k - 2]
    words = {one_digit}
    for base in sizes:
        word = one_digit
        while word.bit_length() <= largest * 2:
            words.add(word)
            word = mask_of(a + b * base for a in range(k - 1) for b in points(word))
    return [w for w in sorted(words) if not bit_conflicts(w, w.bit_length(), k)]


class Instance:
    def __init__(self, n, k):
        self.n = n
        self.k = k
        self.full = (1 << n) - 1
        self.bits = [1 << x for x in range(n)]
        self.edges = tuple(
            mask_of(range(a, a + k * d, d))
            for d in range(1, (n - 1) // (k - 1) + 1)
            for a in range(n - (k - 1) * d)
        )
        self.through = [[] for _ in self.bits]
        for edge in self.edges:
            for x in points(edge):
                self.through[x].append(edge ^ self.bits[x])

    def greedy(self, mask, rng):
        missing = list(points(self.full ^ mask))
        rng.shuffle(missing)
        for x in missing:
            if all(mask & e != e for e in self.through[x]):
                mask |= self.bits[x]
        return mask

    def repair(self, mask, rng, seconds, attempt):
        chosen = list(points(mask))
        missing = list(points(self.full ^ mask))
        rng.shuffle(missing)
        probes = sorted(
            missing[:8],
            key=lambda x: sum(mask & e == e for e in self.through[x]),
        )[:3]
        priorities = Counter()
        for x in probes:
            for edge in self.through[x]:
                if (edge & mask).bit_count() >= self.k - 2:
                    for p in points(edge & mask):
                        priorities[p] += (3 if edge & mask == edge else 1)
        width = min(len(chosen), rng.randint(15, 25))
        if attempt % 4 == 0:
            pivot = rng.choice(chosen)
            order = sorted(chosen, key=lambda x: abs(x - pivot) + 8 * rng.random())
        elif attempt % 4 == 1:
            order = rng.sample(chosen, len(chosen))
        else:
            order = sorted(
                chosen, key=lambda x: 3 * priorities[x] + 9 * rng.random(), reverse=True
            )
        destroyed = mask_of(order[:width])
        fixed = mask ^ destroyed
        mobile = self.full ^ fixed

        # With all the fixed selections present, any singleton edge is forced off.
        prohibited = 0
        for edge in self.edges:
            rest = edge & mobile
            if rest.bit_count() == 1:
                prohibited |= rest
        mobile &= ~prohibited
        pool = list(points(mobile))
        if fixed.bit_count() + len(pool) <= mask.bit_count():
            return None
        model = cp_model.CpModel()
        variables = {x: model.new_bool_var(f"x{x}") for x in pool}
        minimal = set()
        for edge in self.edges:
            if edge & prohibited:
                continue
            rest = edge & mobile
            if rest not in minimal:
                minimal.add(rest)
                model.add_bool_or([~variables[x] for x in points(rest)])
        improve = attempt % 5 != 0
        model.add(sum(variables.values()) >= (mask & mobile).bit_count() + improve)
        for x, var in variables.items():
            model.add_hint(var, int(bool(mask & self.bits[x])))
        solver = cp_model.CpSolver()
        solver.parameters.num_search_workers = 1
        solver.parameters.max_time_in_seconds = seconds
        solver.parameters.random_seed = rng.randrange(1 << 30)
        status = solver.solve(model)
        if status in (cp_model.FEASIBLE, cp_model.OPTIMAL):
            return fixed | mask_of(x for x, var in variables.items() if solver.value(var))
        return None


def add_candidate(pool, mask, limit=28):
    if mask in pool:
        return
    pool.add(mask)
    if len(pool) > limit:
        pool.remove(min(pool, key=int.bit_count))


def search(n, k, previous, seeds, rng, attempts, seconds):
    inst = Instance(n, k)
    pool = set()
    for src in previous | set(seeds):
        span = src.bit_length()
        reflected = mask_of(span - 1 - x for x in points(src))
        for seed in (src, reflected):
            if span <= n:
                shifts = {0, n - span, (n - span) // 2}
            else:
                shifts = {0, n - span, (n - span) // 2}
                shifts.update(rng.randint(n - span, 0) for _ in range(3))
            for shift in sorted(shifts):
                start = (seed << shift if shift >= 0 else seed >> -shift) & inst.full
                add_candidate(pool, inst.greedy(start, rng))
    for _ in range(10):
        add_candidate(pool, inst.greedy(0, rng))
    best = max(pool, key=int.bit_count)
    for attempt in range(attempts):
        ordered = sorted(pool, key=lambda m: (-m.bit_count(), m))
        base = rng.choice(ordered[:8] if attempt % 4 else ordered)
        repaired = inst.repair(base, rng, seconds, attempt)
        if repaired is not None:
            assert not bit_conflicts(repaired, n, k)
            repaired = inst.greedy(repaired, rng)
            add_candidate(pool, repaired)
            if repaired.bit_count() > best.bit_count():
                best = repaired
                print(f"improved {k=} {n=} size={best.bit_count()} at {attempt=}", flush=True)
    return best, set(sorted(pool, key=lambda m: (-m.bit_count(), m))[:10])


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--length", type=int, default=5)
    cli.add_argument("--first", type=int, default=119)
    cli.add_argument("--last", type=int, default=160)
    cli.add_argument("--attempts", type=int, default=180)
    cli.add_argument("--slice", type=float, default=0.045)
    cli.add_argument("--seed", type=int, default=142)
    cli.add_argument("--output", type=Path, required=True)
    cli.add_argument("--descending", action="store_true")
    args = cli.parse_args()
    rng = random.Random(args.seed)
    known = seed_data() if args.length == 5 else {}
    algebraic = constructions(args.length, args.last)
    previous = set()
    ns = list(range(args.first, args.last + 1))
    if args.descending:
        ns.reverse()
    with args.output.open("w", buffering=1) as output:
        for n in ns:
            start = time.monotonic()
            nearby = [v for width, v in known.items() if n - 30 <= width <= n + 10]
            best, previous = search(
                n, args.length, previous, nearby + algebraic, rng, args.attempts, args.slice
            )
            count = best.bit_count()
            print(f"{n} {count} " + " ".join(str(x + 1) for x in points(best)), file=output)
            print(f"finished k={args.length} {n=} {count=} elapsed={time.monotonic()-start:.2f}s",
                  flush=True)


if __name__ == "__main__":
    main()
