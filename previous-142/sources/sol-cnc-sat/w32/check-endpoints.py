"""Independently confirm endpoint propagation in a banded upper-bound CNF."""
import argparse
from collections import defaultdict, deque
from pathlib import Path


def propagated_units(path):
    rows = path.read_text().splitlines()
    p, cnf, nvars, nclauses = rows[0].split()
    assert (p, cnf, int(nclauses)) == ("p", "cnf", len(rows)-1)
    clauses = []
    occurrences = defaultdict(list)
    queue = deque()
    for row in rows[1:]:
        *lits, end = map(int, row.split())
        assert end == 0 and all(0 < abs(x) <= int(nvars) for x in lits)
        for x in lits:
            occurrences[x].append(len(clauses))
        if len(lits) == 1:
            queue.extend(lits)
        clauses.append(lits)

    chosen = set()
    while queue:
        literal = queue.popleft()
        if literal in chosen:
            continue
        if -literal in chosen:
            raise ValueError("contradictory unit propagation")
        chosen.add(literal)
        for i in occurrences[-literal]:
            remaining = []
            for x in clauses[i]:
                if x in chosen:
                    break
                if -x not in chosen:
                    remaining.append(x)
            else:
                if not remaining:
                    raise ValueError("empty clause after unit propagation")
                if len(remaining) == 1:
                    queue.extend(remaining)
    return chosen


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("cnf", type=Path)
    parser.add_argument("points", nargs="+", type=int)
    parser.add_argument("--cubes", type=Path)
    parser.add_argument("--inner-endpoints", type=int, nargs=2)
    parser.add_argument("--size", type=int)
    args = parser.parse_args()
    chosen = propagated_units(args.cnf)
    missing = set(args.points) - chosen
    assert not missing, f"unit propagation did not force {sorted(missing)}"
    print(f"{args.cnf}: unit propagation selects {args.points}")
    if args.inner_endpoints is None:
        return
    left, right = args.inner_endpoints
    inner = {left, right}
    assert args.points == [left - 1, right + 1]
    assert args.cubes is not None and args.size is not None
    cases = ({-left}, {left, -right}, inner)
    counts = [0] * len(cases)
    for row in args.cubes.read_text().splitlines():
        *cube, end = map(int, row.split())
        assert end == 0
        matching = [i for i, case in enumerate(cases) if case <= set(cube)]
        assert len(matching) == 1, cube
        counts[matching[0]] += 1
    assert all(counts), counts
    print(f"{args.cubes}: {counts[0]} leaves omit {left}, {counts[1]} select {left} "
          f"and omit {right}, {counts[2]} select both")
    print(f"Both-selected case: {args.size - 4} of {args.size} points lie in "
          f"[{left + 1}, {right - 1}]")


if __name__ == "__main__":
    main()
