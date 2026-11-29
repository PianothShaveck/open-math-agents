"""Search for larger 5-AP-free sets near verified witness sets."""
import argparse
from itertools import combinations
from pathlib import Path


def deletions(blockers, budget):
    if not blockers:
        return 0
    if budget == 0:
        return None
    shortest = min(blockers, key=int.bit_count)
    while shortest:
        bit = shortest & -shortest
        remaining = tuple(blocker for blocker in blockers if not blocker & bit)
        rest = deletions(remaining, budget - 1)
        if rest is not None:
            return rest | bit
        shortest ^= bit
    return None


def nearby(n, base, progressions, k, max_additions):
    absent = sorted(set(range(1, n + 1)) - base)
    gain = k - len(base)
    blockers = {}
    for ap in progressions:
        missing = tuple(x for x in ap if x not in base)
        assert missing
        if len(missing) <= max_additions:
            blockers.setdefault(missing, []).append(sum(1 << x for x in ap if x in base))
    base_mask = sum(1 << x for x in base)
    for amount in range(gain, max_additions + 1):
        for added in combinations(absent, amount):
            required = tuple(
                hit for size in range(1, amount + 1)
                for subset in combinations(added, size)
                for hit in blockers.get(subset, ())
            )
            cut = deletions(required, amount - gain)
            if cut is not None:
                result = (base_mask & ~cut) | sum(1 << x for x in added)
                return [x for x in range(1, n+1) if result & (1 << x)][:k]
    return None


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("n", type=int)
    parser.add_argument("k", type=int)
    parser.add_argument("max_additions", type=int)
    parser.add_argument("witnesses", type=Path, nargs="+")
    args = parser.parse_args()
    n = args.n
    progressions = [tuple(a+i*d for i in range(5))
                    for a in range(1, n+1) for d in range(1, (n-a)//4+1)]
    seen = set()
    for path in args.witnesses:
        points = sorted(set(map(int, path.read_text().split())))
        if len(points) >= args.k or max(points) - min(points) >= n:
            continue
        for origin in range(1, n - (max(points) - min(points)) + 1):
            for base in (frozenset(x-min(points)+origin for x in points),
                         frozenset(max(points)-x+origin for x in points)):
                if base in seen:
                    continue
                seen.add(base)
                answer = nearby(n, base, progressions, args.k, args.max_additions)
                if answer is not None:
                    assert len(answer) == args.k and not any(set(ap) <= set(answer) for ap in progressions)
                    print(*answer)
                    return
    parser.exit(1, f"No witness at up to {args.max_additions} additions from {len(seen)} seeds\n")


if __name__ == "__main__":
    main()
