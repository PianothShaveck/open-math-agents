#!/usr/bin/env python3
"""Exact CP-SAT neighborhoods around the strongest available search witnesses."""
import argparse
from itertools import combinations
import random
import time

from ortools.sat.python import cp_model

from verify_generate import HERE, PARENT, Witness, progressions, verify


def seeds(n):
    candidates = set()
    for filename in ("frontier-bounds.txt", "ascending.txt", "descending.txt"):
        for row in (HERE / filename).read_text().splitlines():
            width, _, *points = map(int, row.split())
            if abs(width - n) > 4:
                continue
            for offset in range(min(0, width - n), max(0, width - n) + 1):
                candidates.add(tuple(x - offset for x in points if 1 <= x - offset <= n))
    for filename in ("targeted.txt", "n119.txt", "focused.txt"):
        path = HERE / filename
        if not path.exists():
            continue
        for row in path.read_text().splitlines():
            width, _, _, *points = map(int, row.split())
            if width == n:
                candidates.add(tuple(points))
                candidates.add(tuple(n + 1 - x for x in reversed(points)))
    if n <= 120:
        for filename in ("local118-69.txt", "local119-69.txt", "local120-70.txt"):
            points = tuple(map(int, (PARENT / filename).read_text().split()))
            for offset in range(max(0, points[-1] - n) + 1):
                candidates.add(tuple(x - offset for x in points if 1 <= x - offset <= n))
    return candidates


def solve(n, target, allowed, edges, exact, base, attempt, rng, seconds):
    model = cp_model.CpModel()
    x = [None] + [model.new_bool_var(f"x{i}") for i in range(1, n + 1)]
    model.add(sum(x[1:]) == target)
    base = set(base)
    blocked = progressions(base, 5)
    weight = {p: 0 for p in base}
    for ap in blocked:
        for p in ap:
            weight[p] += 10
    # Include variables which can unblock promising additions in the repair.
    off = list(set(range(1, n + 1)) - base)
    rng.shuffle(off)
    for p in off[:8]:
        for edge in edges:
            if p in edge and (set(edge) - {p}) <= base:
                for a in edge:
                    if a in base:
                        weight[a] += 3
    order = sorted(base, key=lambda p: rng.random() * 12 + weight[p], reverse=True)
    window = (19, 23, 27, 32, 36, 41)[attempt % 6]
    if attempt % 13:
        for p in order[window:]:
            model.add(x[p] == 1)
    if n == 117:
        for r, floor in enumerate((7, 9, 9, 7, 7)):
            model.add(sum(x[p] for p in range(1, n + 1) if p % 5 == r) >= floor)
        if attempt % 3 == 0:
            for p in (1, 2, 116, 117):
                model.add(x[p] == 1)
    slack = []
    for edge in edges:
        clause = [~x[p] for p in edge]
        if allowed:
            relax = model.new_bool_var(f"relax_{edge[0]}_{edge[1] - edge[0]}")
            slack.append(relax)
            clause.append(relax)
        model.add_bool_or(clause)
    if slack:
        model.add(sum(slack) <= allowed)
    for r in range(1, 6):
        fibre = x[r::5]
        model.add(sum(fibre) <= exact[len(fibre)] + allowed)
    if n >= 150 and attempt % 5 != 0:
        sparse = min(range(1, 6), key=lambda r: sum(p % 5 == r % 5 for p in base))
        model.add(sum(x[sparse::5]) <= (2, 3, 4, 6)[attempt % 4])
    for width in (105, 109, 113, 115, 116):
        for a in range(1, n - width + 2, 1 if n <= 119 else 3):
            if n - width + exact[width] + allowed < target:
                return None, "INFEASIBLE"
            model.add(sum(x[a:a + width]) <= exact[width] + allowed)
    for p in range(1, n + 1):
        model.add_hint(x[p], int(p in base))
    solver = cp_model.CpSolver()
    solver.parameters.num_search_workers = 1
    solver.parameters.max_time_in_seconds = seconds
    solver.parameters.random_seed = rng.randrange(1 << 30)
    outcome = solver.solve(model)
    if outcome in (cp_model.FEASIBLE, cp_model.OPTIMAL):
        return tuple(p for p in range(1, n + 1) if solver.value(x[p])), solver.status_name(outcome)
    return None, solver.status_name(outcome)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n", type=int)
    parser.add_argument("target", type=int)
    parser.add_argument("allowed", type=int, choices=(0, 1))
    parser.add_argument("seconds", type=int)
    args = parser.parse_args()
    rng = random.Random(142000 + args.n)
    exact = dict(tuple(map(int, row.split())) for row in
                 (PARENT / "b003004.txt").read_text().splitlines() if row.strip())
    exact[116] = 68
    edges = [
        tuple(range(a, a + 5 * d, d))
        for a in range(1, args.n + 1) for d in range(1, (args.n - a) // 4 + 1)
    ]
    candidates = sorted(seeds(args.n), key=lambda w: (-len(w), len(progressions(w, 5)), w))
    if args.n == 117:
        def fits(w):
            return len(w) == 69 and all(sum(p % 5 == r for p in w) >= floor
                                         for r, floor in enumerate((7, 9, 9, 7, 7)))
        candidates = sorted(candidates, key=lambda w: (not fits(w), len(progressions(w, 5))))
    stop = time.monotonic() + args.seconds
    attempt = 0
    outcomes = {}
    while time.monotonic() < stop:
        base = rng.choice(candidates[:12] if attempt % 5 else candidates)
        duration = min((0.12, 0.25, 0.5, 0.85, 1.6, 2.5)[attempt % 6],
                       max(0.01, stop - time.monotonic()))
        sites, status = solve(args.n, args.target, args.allowed, edges, exact, base,
                              attempt, rng, duration)
        outcomes[status] = outcomes.get(status, 0) + 1
        attempt += 1
        if sites:
            conflicts = len(progressions(sites, 5))
            assert conflicts <= args.allowed
            verify(Witness(args.n, sites), 5, conflicts, args.target)
            with (HERE / "focused.txt").open("a") as f:
                print(args.n, args.target, conflicts, *sites, file=f)
            print(f"FOUND {args.n=} {args.target=} {conflicts=}")
            break
    print(f"{args.n=} {args.target=} {args.allowed=} {attempt=} {outcomes=}")


if __name__ == "__main__":
    main()
