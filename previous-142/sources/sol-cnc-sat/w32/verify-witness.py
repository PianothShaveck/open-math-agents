"""Check size, range and 5-AP freedom using a pair-of-endpoints enumeration."""
import argparse
from itertools import combinations
from pathlib import Path


def verify(path, n, k):
    values = tuple(map(int, path.read_text().split()))
    if len(values) != k or len(set(values)) != k:
        raise ValueError(f"expected {k} distinct points, found {len(set(values))}")
    if any(x < 1 or x > n for x in values):
        raise ValueError(f"point outside [1, {n}]")
    points = set(values)
    for a, b in combinations(sorted(points), 2):
        step, remainder = divmod(b - a, 4)
        if not remainder and all(a + i * step in points for i in (1, 2, 3)):
            raise ValueError(f"contains 5-AP {[a+i*step for i in range(5)]}")
    return sum(1 << x for x in points)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("path", type=Path)
    parser.add_argument("n", type=int)
    parser.add_argument("k", type=int)
    args = parser.parse_args()
    try:
        mask = verify(args.path, args.n, args.k)
    except ValueError as err:
        parser.exit(1, f"{args.path}: {err}\n")
    print(f"{args.path}: verified {args.k} distinct 5-AP-free points in [1, {args.n}]; mask={mask}")


if __name__ == "__main__":
    main()
