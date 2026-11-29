#!/usr/bin/env python3
"""Emit the DIMACS formula for a 5-AP-free subset of [1, n] with > bound points."""

import argparse
from dataclasses import dataclass
from itertools import product


@dataclass
class Totalizer:
    outputs: list[int]
    clauses: list[list[int]]


def totalizer(leaves, limit, next_var):
    if len(leaves) == 1:
        return Totalizer(leaves, []), next_var
    middle = len(leaves) // 2
    left, next_var = totalizer(leaves[:middle], limit, next_var)
    right, next_var = totalizer(leaves[middle:], limit, next_var)
    length = min(len(left.outputs) + len(right.outputs), limit)
    outputs = list(range(next_var, next_var + length))

    clauses = left.clauses + right.clauses
    counts = product(range(len(left.outputs) + 1), range(len(right.outputs) + 1))
    for a, b in counts:
        if not 1 <= a + b <= limit + 1:
            continue
        clause = []
        if a:
            clause.append(-left.outputs[a - 1])
        if b:
            clause.append(-right.outputs[b - 1])
        if a + b <= limit:
            clause.append(outputs[a + b - 1])
        clauses.append(clause)
    return Totalizer(outputs, clauses), next_var + length


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("n", type=int, nargs="?", default=48)
    parser.add_argument("bound", type=int, nargs="?", default=32)
    parser.add_argument("--force-tail", type=int, metavar="START",
                        help="require all positions from START through n to be selected")
    args = parser.parse_args()
    n = args.n
    if not 0 <= args.bound < n - 1:
        parser.error("expected 0 <= bound < n - 1")
    limit = n - args.bound - 1
    ap_clauses = [[-(a + k * d) for k in range(5)]
                  for d in range(1, n // 4 + 1)
                  for a in range(1, n - 4 * d + 1)]
    counter, next_var = totalizer([-i for i in range(1, n + 1)], limit, n + 1)
    clauses = ap_clauses + counter.clauses
    if args.force_tail is not None:
        if not 1 <= args.force_tail <= n:
            parser.error("expected 1 <= START <= n")
        clauses += [[i] for i in range(args.force_tail, n + 1)]
    print("p cnf", next_var - 1, len(clauses))
    for clause in clauses:
        print(*clause, 0)


if __name__ == "__main__":
    main()
