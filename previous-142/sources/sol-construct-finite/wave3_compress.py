#!/usr/bin/env python3
"""Restart CaDiCaL from compressed witnesses in immediately larger intervals."""
import argparse
from collections import Counter
from itertools import combinations
import random
import time

from wave3_search import WORK, emit, low_baseline, mask, new_bank, old_bank, points, sat_lns, violations


def compress(bits, deletions):
    for site in reversed(deletions):
        left = (1 << (site - 1)) - 1
        bits = (bits & left) | ((bits >> 1) & ~left)
    return bits


def candidates(k, n, target, bank, rng):
    for row in sorted(set(bank)):
        if len(row) < target:
            continue
        width = row[-1] - row[0] + 1
        gap = width - n
        if not 0 < gap <= 5:
            continue
        original = mask(x + 1 - row[0] for x in row)
        empty = list(points(((1 << width) - 1) ^ original))
        if gap <= 2:
            holes = combinations(empty, gap)
        else:
            holes = (tuple(sorted(rng.sample(empty, gap))) for _ in range(180))
        for sites in holes:
            bits = compress(original, sites)
            while bits.bit_count() > target:
                counts = Counter(x for edge in violations(k, n, bits) for x in points(edge))
                drop = max(counts, key=counts.get) if counts else rng.choice(list(points(bits)))
                bits ^= 1 << (drop - 1)
            yield bits


def search(n, target, args, output, work):
    rng = random.Random(args.seed + n)
    k = args.k
    bank = old_bank(k, n) + list(new_bank(k))
    starts = {}
    for bits in set(candidates(k, n, target, bank, rng)):
        bad = sum(1 for _ in violations(k, n, bits))
        if not bad:
            emit(output, n, bits)
            print(f"k={k} N={n} target={target} direct compression succeeded", flush=True)
            return
        if bad <= 10:
            starts[bits] = bad
    if not starts:
        print(f"k={k} N={n} target={target} no compressed starts with at most 10 APs", flush=True)
        return
    # Separate near-identical starts, including opposite reflections.
    chosen = []
    pool = sorted(starts, key=lambda bits: (starts[bits], bits))[:220]
    for bits in pool:
        if all((bits ^ prior).bit_count() >= 4 for prior in chosen):
            chosen.append(bits)
    print(f"k={k} N={n} target={target} selected {len(chosen)} starts from {len(starts)}, "
          f"best {min(starts.values())} APs", flush=True)
    stop = time.monotonic() + args.seconds
    attempts = Counter()
    for attempt in range(args.rounds):
        if time.monotonic() >= stop:
            break
        seed = chosen[attempt % min(36, len(chosen))]
        result, status = sat_lns(k, n, target, seed, rng, work, attempt,
                                 symmetric=(k == 5 and n == 119 and attempt % 9 == 4),
                                 deep=True, exact_windows=k == 5 and n <= 119)
        attempts[status] += 1
        if result:
            emit(output, n, result)
            break
    print(f"k={k} N={n} target={target} compressed-seed LNS {dict(attempts)}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("widths", nargs="+", type=int)
    parser.add_argument("--k", type=int, choices=(4, 5, 6), default=5)
    parser.add_argument("--seconds", type=int, default=4)
    parser.add_argument("--rounds", type=int, default=100)
    parser.add_argument("--seed", type=int, default=14205)
    args = parser.parse_intermixed_args()
    best = low_baseline()
    work = WORK / f"compress-{args.seed}"
    work.mkdir(exist_ok=True)
    with (WORK / f"k{args.k}-compressed-{args.seed}.txt").open("a", buffering=1) as output:
        for n in args.widths:
            search(n, best[args.k, min(200, n)] + 1, args, output, work)
