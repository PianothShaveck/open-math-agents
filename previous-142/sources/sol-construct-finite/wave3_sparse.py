#!/usr/bin/env python3
"""Search four dense mod-5 fibres and complete the fifth from its unblocked sites."""
import argparse
from collections import Counter
from functools import lru_cache
import math
import random
import time

from wave3_search import WORK, emit, greedy, known_five, low_baseline, mask, points, shifts, violations


@lru_cache(maxsize=12)
def domains(width, seed):
    rng = random.Random(seed + width)
    known = known_five()
    optimum = known[width].size
    bank = set()
    for m in range(max(1, width - 7), width + 8):
        bank.update(shifts(known[m].sites, width, 8))
    closest = sorted(bank, key=lambda b: (-b.bit_count(), b))[:45]
    for _ in range(520):
        row = rng.choice(closest)
        removed = rng.sample(list(points(row)), min(row.bit_count(), rng.choice((1, 2, 2, 3, 4))))
        reduced = row ^ mask(removed)
        row = greedy(5, width, reduced, rng)
        if row.bit_count() >= optimum - 3:
            bank.add(row)
            if row.bit_count() >= optimum - 1 and rng.randrange(4) == 0:
                closest.append(row)
    by_size = {}
    for b in bank:
        by_size.setdefault(b.bit_count(), []).append(b)
    for sizes in by_size.values():
        sizes.sort()
        rng.shuffle(sizes)
    return {size: rows for size, rows in by_size.items() if size >= optimum - 4}


def available(dense, full_sparse, differences):
    possible = dense | full_sparse
    available = full_sparse
    for d in differences:
        active = possible & (possible >> d) & (possible >> (2*d)) & (possible >> (3*d)) & (possible >> (4*d))
        if active:
            available &= ~(active | (active << d) | (active << (2*d)) |
                           (active << (3*d)) | (active << (4*d)))
            if not available:
                break
    return available


def search(n, goal, seconds, seed):
    rng = random.Random(seed + n)
    stop = time.monotonic() + seconds
    records = Counter()
    best = 0
    near = set()
    with (WORK / f"k5-sparse-{seed}.txt").open("a", buffering=1) as out:
        for restart in range(1000000):
            if time.monotonic() >= stop:
                break
            sparse = 1 + (restart % 5)
            dense_r = [r for r in range(1, 6) if r != sparse]
            differences = [d for d in range(1, (n + 3) // 4) if d % 5]
            rng.shuffle(differences)
            full_sparse = mask(range(sparse, n + 1, 5))
            fibres = []
            for r in dense_r:
                width = (n - r) // 5 + 1
                mapped = {
                    size: [mask(r + 5 * (x - 1) for x in points(b)) for b in bank]
                    for size, bank in domains(width, seed).items()
                }
                # Retain the best exact fibres along with moderately thinned variants.
                sizes = sorted(mapped, reverse=True)
                fibres.append([b for size in sizes[:3] for b in mapped[size]])
            current = [rng.choice(bank[:max(4, len(bank)//7)]) for bank in fibres]
            checked = 0

            def evaluate(chosen):
                dense = chosen[0] | chosen[1] | chosen[2] | chosen[3]
                open_bits = available(dense, full_sparse, differences)
                ap_free = dense
                while open_bits:
                    bit = open_bits & -open_bits
                    open_bits ^= bit
                    trial = ap_free | bit
                    # Crossing APs are already blocked. Only this fibre can change.
                    fibre = trial & full_sparse
                    if not any(violations(5, n, fibre)):
                        ap_free = trial
                return ap_free.bit_count(), ap_free

            score, witness = evaluate(current)
            for iteration in range(1000):
                at = rng.randrange(4)
                candidate = current[:]
                bank = fibres[at]
                donor = rng.choice(bank)
                if iteration % 5 == 0:
                    # Mix the top-cardinality component more frequently.
                    donor = rng.choice(bank[:max(3, len(bank)//8)])
                candidate[at] = donor
                if rng.randrange(8) == 0:
                    second = (at + rng.randrange(1, 4)) % 4
                    candidate[second] = rng.choice(fibres[second])
                new_score, new_witness = evaluate(candidate)
                checked += 1
                heat = max(.42, 1.3 - .0009 * iteration)
                if new_score >= score or rng.random() < math.exp((new_score - score) / heat):
                    current, score, witness = candidate, new_score, new_witness
                if new_score > best:
                    best = new_score
                    if best >= goal:
                        if any(violations(5, n, new_witness)):
                            raise RuntimeError("invalid sparse fibre completion")
                        emit(out, n, new_witness)
                        print(f"N={n} new={best} target={goal} omitted={sparse} checks={sum(records.values())+checked}",
                              flush=True)
                        goal = best + 1
                if n == 119 and new_score == 69 and len(near) < 24:
                    near.add(new_witness)
                if iteration % 50 == 0 and time.monotonic() >= stop:
                    break
            records[sparse] += checked
    if n == 119:
        with (WORK / f"focus-119-sparse{seed}.raw").open("a") as out:
            for bits in sorted(near):
                if any(violations(5, n, bits)):
                    raise RuntimeError("invalid sparse near-seed")
                print(n, bits.bit_count(), 0, *points(bits), file=out)
    print(f"N={n} best={best} attempts={dict(records)}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("widths", nargs="+", type=int)
    parser.add_argument("--seconds", type=int, default=4)
    parser.add_argument("--seed", type=int, default=5142)
    options = parser.parse_intermixed_args()
    baseline = low_baseline()
    from pathlib import Path
    frontier = {}
    if Path("wave3-frontier.tsv").exists():
        for line in Path("wave3-frontier.tsv").read_text().splitlines()[1:]:
            k, n, _, best, _ = map(int, line.split())
            if k == 5:
                frontier[n] = best
    for n in options.widths:
        search(n, max(baseline[5, min(200, n)], frontier.get(n, 0)) + 1, options.seconds, options.seed)
