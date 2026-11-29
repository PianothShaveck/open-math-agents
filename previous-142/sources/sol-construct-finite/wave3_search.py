#!/usr/bin/env python3
"""Construct, improve, and compare finite progression-free witnesses."""
import argparse
from collections import Counter
from functools import lru_cache
from itertools import product
from pathlib import Path
import random
import subprocess
import time

from verify_generate import HERE, PARENT, read_table
from wave2_search import CADICAL, CNF, base_rows, load_rows

WORK = HERE / "wave3-work"
LIMITS = {4: (117, 240), 5: (117, 260), 6: (117, 240), 7: (60, 240), 8: (60, 240)}


def mask(sites):
    return sum(1 << (x - 1) for x in sites)


def points(bits):
    while bits:
        bit = bits & -bits
        yield bit.bit_length()
        bits ^= bit


def violations(k, n, bits):
    for d in range(1, (n - 1) // (k - 1) + 1):
        starts = bits & (bits >> d)
        for j in range(2, k):
            starts &= bits >> (j * d)
        for a in points(starts):
            yield mask(range(a, a + k * d, d))


@lru_cache(maxsize=5)
def geometry(k, n):
    through = [[] for _ in range(n + 1)]
    edges = []
    for d in range(1, (n - 1) // (k - 1) + 1):
        for a in range(1, n - (k - 1) * d + 1):
            row = tuple(range(a, a + k * d, d))
            edge = mask(row)
            edges.append((edge, row))
            for x in row:
                through[x].append(edge ^ (1 << (x - 1)))
    return edges, through


def clean(k, n, bits, rng):
    while bad := list(violations(k, n, bits)):
        counts = Counter(x for edge in bad for x in points(edge))
        drop = max(counts, key=lambda x: (counts[x], rng.random()))
        bits ^= 1 << (drop - 1)
    return bits


def greedy(k, n, bits, rng):
    _, through = geometry(k, n)
    missing = list(points(((1 << n) - 1) ^ bits))
    rng.shuffle(missing)
    for x in missing:
        if all(bits & edge != edge for edge in through[x]):
            bits |= 1 << (x - 1)
    return bits


def shifts(sites, n, margin=5):
    origin, span = sites[0] - 1, sites[-1] - sites[0] + 1
    gap = n - span
    offsets = {0, gap, gap // 2}
    if abs(gap) <= margin:
        offsets.update(range(min(gap, 0), max(gap, 0) + 1))
    for shift in offsets:
        yield mask(x - origin + shift for x in sites if 1 <= x - origin + shift <= n)
        yield mask(span + 1 - x + origin + shift for x in sites
                   if 1 <= span + 1 - x + origin + shift <= n)


@lru_cache(maxsize=1)
def known_five():
    return read_table()


def fertile(k, n, rng):
    prime = 3 if k == 4 else 5 if k < 7 else 7
    digit_width = 1
    while prime**digit_width < n:
        digit_width += 1
    candidates = set()
    for omitted in product(range(prime), repeat=digit_width):
        bits = mask(x + 1 for x in range(n) if all(
            x // prime**j % prime != r for j, r in enumerate(omitted)))
        candidates.add(bits)
    if k in (5, 6):
        # Product with a different translated or reflected exact 5-free fibre.
        known = known_five()
        for omit in range(1, 6):
            for trial in range(8):
                row = []
                for r in range(1, 6):
                    if r == omit:
                        continue
                    width = (n - r) // 5 + 1
                    sites = known[width].sites
                    direct = trial == 0 or rng.randrange(2)
                    row.extend(r + 5 * ((x - 1) if direct else (width - x)) for x in sites)
                candidates.add(mask(row))
    elif k >= 7:
        cached_fibres = small_fibres(k)
        for omit in range(1, 8):
            for trial in range(7):
                row = []
                for r in range(1, 8):
                    if r == omit:
                        continue
                    width = (n - r) // 7 + 1
                    choices = cached_fibres.get(width, ())
                    if choices and trial != 6:
                        fibre = choices[trial % len(choices)]
                        if trial and rng.randrange(2):
                            fibre = mask(width + 1 - x for x in points(fibre))
                    else:
                        fibre = greedy(k, width, 0, rng)
                    row.extend(r + 7 * (x - 1) for x in points(fibre))
                candidates.add(mask(row))
    return sorted(candidates, key=lambda bits: (-bits.bit_count(), bits))[:12]


@lru_cache(maxsize=12)
def stanley(k, n):
    # Start the greedy k-AP-free sequence from several legal initial segments.
    rows = []
    for initial in ((), (1, 3), (1, 2, 5), (1, 4, 5), (2, 3, 5),
                    (1, 2, 4, 8), (1, 2, 4, 5, 9)):
        bits = mask(initial)
        for x in range((initial[-1] if initial else 0) + 1, n + 1):
            for d in range(1, (x - 1) // (k - 1) + 1):
                if all(bits & (1 << (x - 1 - j * d)) for j in range(1, k)):
                    break
            else:
                bits |= 1 << (x - 1)
        rows.append(bits)
    return rows


def projected(k, n, rng):
    best = set()
    scores = Counter()

    def compare(family, bits):
        bits = clean(k, n, bits, rng)
        scores[family] = max(scores[family], bits.bit_count())
        bits = greedy(k, n, bits, rng)
        seed = family + "_greedy"
        scores[seed] = max(scores[seed], bits.bit_count())
        best.add(bits)

    for modulus in (n, n + 1, n + 7, 2 * n + 1, 3 * n + 1):
        for a in (1, -1, rng.randrange(1, modulus), rng.randrange(1, modulus)):
            for b, c in ((0, 0), (0, modulus // 8), (1, modulus // 4),
                         (rng.randrange(modulus), rng.randrange(modulus))):
                for degree in (1, 2):
                    sites = []
                    for x in range(1, n + 1):
                        sheet, residue = divmod(4 * ((a * x**degree + b * x + c) % modulus), modulus)
                        if (4 if sheet else 3) * residue < modulus:
                            sites.append(x)
                    compare("quad_block_repaired", mask(sites))
    for digits, base in product((2, 3, 4), (4, 5, 7, 8, 10, 12, 15, 17, 20)):
        half = (base + 1) // 2
        shells = {}
        for vector in product(range(half), repeat=digits):
            value = sum(x * base**j for j, x in enumerate(vector))
            # Beyond these windows, even the low-end clipping has no extra leverage.
            if value >= 4 * n:
                continue
            radius = sum((2 * x - half + 1)**2 for x in vector)
            shells.setdefault(radius, []).append(value + 1)
        for sites in sorted(shells.values(), key=len, reverse=True)[:3]:
            for bits in shifts(sorted(sites), n):
                compare("behrend_shell", bits)
        # A nonconstant affine digit vector has squared norm with positive
        # quadratic coefficient at least 4, so k samples span at least this much.
        min_span = 4 * (((k - 1)**2) // 4)
        annuli = [sorted(x for radius, shell in shells.items() if r <= radius < r + min_span
                        for x in shell) for r in shells]
        for sites in sorted(annuli, key=len, reverse=True)[:3]:
            for bits in shifts(sites, n):
                if any(violations(k, n, bits)):
                    raise RuntimeError("Rankin annulus unexpectedly contains a progression")
                compare("rankin_annulus", bits)
    return sorted(best, key=lambda bits: (-bits.bit_count(), bits))[:12], scores


@lru_cache(maxsize=2)
def small_fibres(k):
    bank = {}
    path = WORK / f"fibres{k}.txt"
    if path.exists():
        for n, _, _, sites in load_rows(path):
            bank.setdefault(n, []).append(mask(sites))
    return bank


def prepare_fibres(args):
    k = args.k
    rng = random.Random(args.seed)
    work = WORK / f"fibres{k}"
    work.mkdir(exist_ok=True)
    with (WORK / f"fibres{k}.txt").open("w", buffering=1) as output:
        for n in range(6, 36):
            bank = {greedy(k, n, 0, rng) for _ in range(48)}
            best = max(bits.bit_count() for bits in bank)
            edges, _ = geometry(k, n)
            pool = set(range(1, n + 1))
            while best < n:
                cnf = CNF(n)
                cnf.clauses.extend(tuple(-x for x in row) for _, row in edges)
                cnf.at_most([-x for x in sorted(pool)], n - best - 1)
                try:
                    sites, status = cnf.solve(pool, work, rng, 15000, CADICAL)
                except subprocess.TimeoutExpired:
                    break
                if status != "SAT":
                    break
                bits = mask(sites)
                if bits.bit_count() <= best or any(violations(k, n, bits)):
                    raise RuntimeError("invalid fibre model")
                best = bits.bit_count()
                bank.add(bits)
            for bits in sorted(bank, key=lambda b: (-b.bit_count(), b))[:6]:
                emit(output, n, bits)
            print(f"k={k} fibre N={n} best={best}", flush=True)


def old_bank(k, n):
    if k <= 6:
        bank = [sites for _, _, bad, sites in base_rows(k) if not bad]
    else:
        bank = []
    for line in (HERE / "wave2-witnesses.txt").read_text().splitlines():
        if line.startswith("#"):
            continue
        length, width, _, *sites = map(int, line.split())
        if length <= k and abs(n - width) <= 40:
            bank.append(tuple(sites))
    if k >= 5:
        for name in ("sym117-68", "local118-69", "local119-69", "local120-70", "lower123"):
            bank.append(tuple(map(int, (PARENT / f"{name}.txt").read_text().split())))
    return bank


def new_bank(k):
    for path in sorted(WORK.glob(f"k{k}-*.txt")):
        for line in path.read_text().splitlines():
            n, count, *sites = map(int, line.split())
            # A concurrent writer can be between writes.
            if len(sites) == count and sites and 1 <= sites[0] <= sites[-1] <= n:
                yield tuple(sites)


def seeds(k, n, rng, extra, compare):
    clean_bank = set(fertile(k, n, rng))
    for bits in stanley(k, n):
        clean_bank.update(shifts(tuple(points(bits)), n))
    for row in old_bank(k, n) + list(new_bank(k)) + extra:
        if row and abs(n - row[-1] + row[0] - 1) <= 47:
            clean_bank.update(shifts(row, n))
    scores = Counter()
    if compare:
        rows, scores = projected(k, n, rng)
        clean_bank.update(rows)
    best = sorted(clean_bank, key=lambda bits: (-bits.bit_count(), bits))[:45]
    best = set(best + [greedy(k, n, bits, rng) for bits in best[:35] + [0] * 5])
    return sorted(best, key=lambda bits: (-bits.bit_count(), bits)), scores


def sat_lns(k, n, target, bits, rng, work, attempt, symmetric=False, deep=False, exact_windows=False):
    full = (1 << n) - 1
    # Fold variables at the midpoint for the reflection-symmetric restarts.
    rep = tuple(min(x, n + 1 - x) if symmetric else x for x in range(n + 1))
    variables = set(rep[1:])
    selected = Counter(rep[x] for x in points(bits))
    broken = [set(rep[x] for x in points(bad)) for bad in violations(k, n, bits)]
    pressure = Counter(x for edge in broken for x in edge)
    if symmetric:
        selected = {x for x, v in selected.items() if v == 2 or 2 * x == n + 1}
    else:
        selected = set(selected)
    forced = set()
    if k == 5 and (n, target) == (117, 69):
        # The established exact value r_5(115) = 67 forces these four points.
        forced.update(rep[x] for x in (1, 2, 116, 117))
    if symmetric and n % 2:
        center = (n + 1) // 2
        if target % 2:
            forced.add(center)
        else:
            variables.remove(center)
            selected.discard(center)

    pivot = rng.randint(1, n)
    focus = rng.randrange(7)
    width = (25, 28, 31, 34, 37, 40)[attempt % 6]
    if symmetric:
        width = max(20, width - 8)
    if attempt % 17 == 16:
        # Broader selected-only neighborhood with conflict-bounded solving.
        width += 20
    off = variables - selected
    prefer = rng.randrange(5)

    def rank(x):
        shape = -abs(x - pivot) * 0.04 if focus == 0 else 0
        if focus in (1, 2):
            shape += 0.95 if x % 5 == prefer else 0
        return (3 * pressure[x] + shape + rng.random() * 3, x)

    ranked = sorted(variables - forced, key=rank, reverse=True)
    max_distance = None
    if exact_windows and not symmetric and attempt % 7 in (0, 3):
        mobile = variables - forced
        max_distance = (3, 4, 5, 6, 8)[(attempt // 7) % 5]
    elif deep and not symmetric and attempt % 4 in (1, 2):
        # Force one promising insertion and free points in its nearly complete APs.
        _, through = geometry(k, n)
        choices = sorted(off, key=lambda x: (
            sum(bits & edge == edge for edge in through[x]) + rng.random() * 4
        ))
        if choices:
            insertion = rng.choice(choices[:8])
            forced.add(insertion)
            for edge in through[insertion]:
                missing = edge & ~bits
                if not missing or (missing.bit_count() == 1 and rng.randrange(3) == 0):
                    for x in points(edge & bits):
                        pressure[x] += 1
            ranked = sorted(selected - forced, key=rank, reverse=True)
        mobile = (off - forced) | set(ranked[:width])
    elif deep and not symmetric and attempt % 4 == 3:
        # Free a full mod-5 fibre and its competing points in the other fibres.
        best_residue = min(range(5), key=lambda r: (
            sum(x % 5 == r for x in selected) + rng.randrange(13)
        ))
        in_fibre = {x for x in variables - forced if x % 5 == best_residue}
        for a in in_fibre - selected:
            for edge in geometry(k, n)[1][a]:
                if bits & edge == edge:
                    for x in points(edge & bits):
                        pressure[x] += 1
        ranked = sorted(selected - in_fibre - forced, key=rank, reverse=True)
        mobile = (off - forced) | in_fibre | set(ranked[:width // 2])
    elif symmetric or attempt % 5 in (0, 1):
        # Keep selected points and leave the currently empty positions available.
        ranked = [x for x in ranked if x in selected]
        mobile = off | set(ranked[:max(12, width // 2)])
    else:
        mobile = set(ranked[:width])
    fixed_on = (selected - mobile) | forced
    fixed_off = variables - fixed_on - mobile
    on_mask, off_mask = mask(fixed_on), mask(fixed_off)
    if symmetric:
        on_mask = mask(x for x in range(1, n + 1) if rep[x] in fixed_on)
        off_mask = full ^ mask(x for x in range(1, n + 1) if rep[x] in variables - fixed_off)
    if on_mask.bit_count() > target:
        return None, "FIXED"
    if n - off_mask.bit_count() < target:
        return None, "CAPACITY"
    edges, _ = geometry(k, n)
    clauses = set()
    blocked = set()
    for edge, row in edges:
        if edge & off_mask:
            continue
        remainder = edge & ~on_mask
        if not remainder:
            return None, "FIXED"
        if symmetric:
            option = tuple(sorted({rep[x] for x in row if remainder & (1 << (x - 1))}))
        else:
            option = tuple(points(remainder))
        if len(option) == 1:
            blocked.add(option[0])
        else:
            clauses.add(option)
    pool = mobile - fixed_on - blocked
    literals = []
    for x in sorted(pool):
        weight = 2 if symmetric and 2 * x != n + 1 else 1
        literals.extend([-x] * weight)
    drop_limit = len(literals) + on_mask.bit_count() - target
    if drop_limit < 0:
        return None, "CAPACITY"
    cnf = CNF(n)
    cnf.clauses = [tuple(-x for x in edge) for edge in sorted(clauses)
                   if blocked.isdisjoint(edge)]
    cnf.at_most(literals, drop_limit)
    if exact_windows:
        cnf.at_most([-x for x in literals], target - on_mask.bit_count())
        if max_distance is not None:
            absent = selected - fixed_on - pool
            cnf.at_most([-x for x in sorted(selected & pool)], max_distance - len(absent))
    if k == 5 and n <= 119:
        exact = known_five()
        for r in range(1, 6):
            bound = exact[(n - r) // 5 + 1].size
            fixed = sum(x % 5 == r % 5 for x in points(on_mask))
            options = [rep[x] for x in range(r, n + 1, 5) if rep[x] in pool]
            cnf.at_most(options, bound - fixed)
            if exact_windows and not symmetric and attempt % 11 in (5, 8):
                seed_count = sum(x % 5 == r % 5 for x in points(bits))
                cap = min(bound, seed_count + (attempt % 11 == 8))
                cnf.at_most(options, cap - fixed)
        if exact_windows:
            for span in range(96, 116):
                outside_needed = target - exact[span].size
                if span < 115 and exact[span].size == exact[span + 1].size:
                    continue
                for a in range(1, n - span + 2):
                    outside = full ^ (((1 << span) - 1) << (a - 1))
                    fixed = (on_mask & outside).bit_count()
                    options = [-rep[x] for x in points(outside) if rep[x] in pool]
                    cnf.at_most(options, len(options) + fixed - outside_needed)
        else:
            for span in (109, 113, 115):
                for a in range(1, n - span + 2):
                    fixed = ((on_mask >> (a - 1)) & ((1 << span) - 1)).bit_count()
                    cnf.at_most([rep[x] for x in range(a, a + span) if rep[x] in pool],
                                exact[span].size - fixed)
    try:
        found, status = cnf.solve(pool, work, rng, (2500, 6500, 16000)[attempt % 3], CADICAL)
    except subprocess.TimeoutExpired:
        return None, "TIMEOUT"
    if found is None:
        return None, status
    result = on_mask | mask(x for x in range(1, n + 1) if rep[x] in found)
    if result.bit_count() < target or any(violations(k, n, result)):
        raise RuntimeError("CaDiCaL returned an invalid model")
    return result, status


def low_baseline():
    from verify_wave2 import baseline
    old = {key: value for key, (value, _) in baseline().items()}
    for line in (HERE / "wave2-improvements.tsv").read_text().splitlines()[1:]:
        k, n, _, size, _ = line.split("\t")
        old[int(k), int(n)] = int(size)
    return old


def emit(output, n, bits):
    print(n, bits.bit_count(), *points(bits), file=output, flush=True)


def broad(args):
    k = args.k
    rng = random.Random(args.seed)
    width_lo, width_hi = LIMITS[k]
    widths = args.widths or list(range(width_lo, width_hi + 1))
    if args.reverse:
        widths = widths[::-1]
    baseline = low_baseline()
    outpath = WORK / f"k{k}-{args.tag}.txt"
    work = WORK / f"k{k}-{args.tag}"
    work.mkdir(exist_ok=True)
    start = time.monotonic()
    carry = []
    with outpath.open("a", buffering=1) as output:
        for n in widths:
            if time.monotonic() - start >= args.seconds:
                break
            compare = k >= 7 and (n == widths[0] or n == widths[-1] or n % 12 == 0)
            bank, stats = seeds(k, n, rng, carry, compare)
            best = bank[0]
            start_size = best.bit_count()
            base = baseline.get((k, min(n, 200)), 0)
            emit(output, n, best)
            sat_stats = Counter()
            for outer in range(args.rounds):
                target = max(base + 1, best.bit_count() + 1)
                if outer == 0 and args.tabu:
                    seedpath, resultpath = work / "tabu.seed", work / "tabu.result"
                    seedpath.write_text("".join(" ".join(map(str, points(b))) + "\n" for b in bank))
                    resultpath.unlink(missing_ok=True)
                    subprocess.run([str(WORK / "construct"), str(n), str(target), str(args.tabu),
                                    "1", str(rng.randrange(1 << 31)), str(resultpath),
                                    str(k), str(seedpath)], check=True, stdout=subprocess.DEVNULL)
                    near_tabu = []
                    for _, _, bad, sites in load_rows(resultpath, True):
                        candidate = mask(sites)
                        if bad:
                            near_tabu.append(candidate)
                        elif candidate.bit_count() > best.bit_count():
                            best = greedy(k, n, candidate, rng)
                            emit(output, n, best)
                            stats["tabu"] = best.bit_count()
                    bank[1:1] = reversed(near_tabu[-8:])
                    target = max(base + 1, best.bit_count() + 1)
                seed = best if outer % 4 == 0 else rng.choice(bank[:22])
                result, status = sat_lns(k, n, target, seed, rng, work, outer, deep=args.deep)
                sat_stats[status] += 1
                if result:
                    best = greedy(k, n, result, rng)
                    bank.insert(0, best)
                    emit(output, n, best)
                    stats["sat"] = best.bit_count()
            carry = [tuple(points(best))] + carry[:14]
            print(f"k={k} N={n} baseline={base} seed={start_size} best={best.bit_count()} "
                  f"search={dict(sat_stats)} sources={dict(stats)}", flush=True)


def focus(args):
    n = args.focus
    k = 5
    rng = random.Random(args.seed)
    goal = {117: 69, 119: 70}[n]
    start = time.monotonic()
    work = WORK / f"focus-{n}-{args.tag}"
    work.mkdir(exist_ok=True)
    bank, _ = seeds(k, n, rng, [], False)
    near = set()
    for path in [HERE / "n119.txt", HERE / "targeted.txt", *sorted((HERE / "wave2-work").glob("focus*.txt"))]:
        for width, _, _, sites in load_rows(path, True):
            if width == n:
                near.add(mask(sites))
                near.add(mask(n + 1 - x for x in sites))
    for path in WORK.glob(f"focus-{n}-*.raw"):
        for width, _, _, sites in load_rows(path, True):
            if width == n:
                near.add(mask(sites))
    near = sorted(near, key=lambda b: (b.bit_count() != goal, len(list(violations(k, n, b))), b))
    if args.window and near:
        diverse = [near[0]]
        remaining = set(near[1:])
        while remaining and len(diverse) < 32:
            best = max(remaining, key=lambda b: (
                min((b ^ old).bit_count() for old in diverse)
                - 4 * len(list(violations(k, n, b))),
                b,
            ))
            diverse.append(best)
            remaining.remove(best)
        near = diverse
    bank = near[:32 if args.window else 12] + bank
    if near:
        print(f"N={n} seed sizes/APs={[(b.bit_count(), len(list(violations(k, n, b)))) for b in near[:8]]}",
              flush=True)
    stats = Counter()
    attempt = 0
    while time.monotonic() - start < args.seconds:
        if attempt % 125 == 0 and attempt:
            print(f"N={n} rounds={attempt} {dict(stats)}", flush=True)
            for path in WORK.glob(f"focus-{n}-*.raw"):
                for width, _, bad, sites in load_rows(path, True):
                    if width == n and bad <= 3:
                        candidate = mask(sites)
                        if candidate not in bank:
                            bank.insert(0, candidate)
                        if bad == 0 and len(sites) >= goal:
                            with (WORK / f"k5-{args.tag}-{n}.txt").open("a") as output:
                                emit(output, n, candidate)
                            return
        symmetric = not args.unrestricted and attempt % 9 == 3
        seed = bank[0] if attempt % 5 == 0 else rng.choice(bank[:47 if args.window else 26])
        result, status = sat_lns(k, n, goal, seed, rng, work, attempt, symmetric,
                                 deep=args.deep, exact_windows=args.window)
        stats[("reflection" if symmetric else "unrestricted") + ":" + status] += 1
        attempt += 1
        if result:
            with (WORK / f"k5-{args.tag}-{n}.txt").open("a") as output:
                emit(output, n, result)
            print(f"N={n} SAT at {attempt}: {dict(stats)}", flush=True)
            return
    print(f"N={n} rounds={attempt} {dict(stats)}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("k", type=int, choices=LIMITS)
    parser.add_argument("widths", type=int, nargs="*")
    parser.add_argument("--focus", type=int, choices=(117, 119))
    parser.add_argument("--unrestricted", action="store_true")
    parser.add_argument("--reverse", action="store_true")
    parser.add_argument("--prepare-fibres", action="store_true")
    parser.add_argument("--deep", action="store_true")
    parser.add_argument("--window", action="store_true")
    parser.add_argument("--tag", required=True)
    parser.add_argument("--seed", type=int, default=142)
    parser.add_argument("--seconds", type=int, default=350)
    parser.add_argument("--rounds", type=int, default=7)
    parser.add_argument("--tabu", type=int, default=0)
    args = parser.parse_intermixed_args()
    if args.prepare_fibres:
        prepare_fibres(args)
    elif args.focus:
        focus(args)
    else:
        broad(args)
