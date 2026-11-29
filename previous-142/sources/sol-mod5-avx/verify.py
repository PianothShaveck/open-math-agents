#!/usr/bin/env python3
"""Independent coordinate CNF, witness checks, and campaign coverage audit."""
import argparse
from collections import Counter
from itertools import combinations, product
from pathlib import Path
import re


def aps(n):
    for last in range(5, n + 1):
        for d in range(1, (last - 1) // 4 + 1):
            yield tuple(last - i * d for i in range(5))


def constraints(n, k, mode):
    if mode == "plain":
        return
    for length, cap in ((112, 66), (108, 65), (104, 64)):
        for split in range(n - length + 1):
            yield list(range(1, split + 1)) + list(range(split + length + 1, n + 1)), k - cap
    if n == 117:
        # The tighter parity bounds apply specifically to size 69.
        # Certificates and independent checks live in w2-4-parity.
        odd_cap, even_cap = (39, 38) if k == 69 else (40, 39)
        yield list(range(2, n + 1, 2)), k - odd_cap
        yield list(range(1, n + 1, 2)), k - even_cap


class CNF:
    def __init__(self, n):
        self.n = n
        self.clauses = []

    def var(self):
        self.n += 1
        return self.n

    def add(self, *clause):
        self.clauses.append(clause)

    def thresholds(self, sites, cap):
        """Full unary sums up to cap using disjoint, balanced child counts."""
        if not sites or cap <= 0:
            return []
        if len(sites) == 1:
            return sites.copy()
        middle = len(sites) // 2
        a = self.thresholds(sites[:middle], cap)
        b = self.thresholds(sites[middle:], cap)
        out = [self.var() for _ in range(min(len(sites), cap))]
        for i, j in product(range(len(a) + 1), range(len(b) + 1)):
            k = i + j
            if 0 < k <= len(out):
                self.add(*([-a[i - 1]] if i else []), *([-b[j - 1]] if j else []),
                         out[k - 1])
            if k < len(out):
                self.add(*(a[i:i + 1]), *(b[j:j + 1]), -out[k])
        return out

    def interval(self, sites, lower, upper, endpoint_units):
        lower -= sum(x in endpoint_units for x in sites)
        upper -= sum(x in endpoint_units for x in sites)
        sites = [x for x in sites if x not in endpoint_units]
        if upper < 0 or lower > len(sites) or lower > upper:
            self.add()
            return
        lower, upper = max(0, lower), min(len(sites), upper)
        if lower == len(sites):
            for x in sites:
                self.add(x)
            return
        if upper == 0:
            for x in sites:
                self.add(-x)
            return
        # Count literals of whichever polarity makes the counter shorter.
        if lower > len(sites) - upper:
            sites = [-x for x in sites]
            lower, upper = len(sites) - upper, len(sites) - lower
        cap = upper + 1 if upper < len(sites) else lower
        root = self.thresholds(sites, cap)
        if lower > 0:
            self.add(root[lower - 1])
        if upper < len(sites):
            self.add(-root[upper])

    def fiber_bdd(self, sites, select, endpoint_units):
        import numpy as np

        width = len(sites)
        universe = (1 << width) - 1
        holes = [1 << i for i, x in enumerate(sites) if x not in endpoint_units]
        masks = np.fromiter((universe ^ sum(group) for group in combinations(holes, width - select)),
                            dtype=np.uint32)
        for edge in aps(width):
            code = sum(1 << (i - 1) for i in edge)
            masks = masks[masks & code != code]

        # Intern full Shannon nodes from the leaves. True and false here
        # are Python Booleans. All DIMACS variables have absolute value > 1.
        unique = {}

        def add_simplified(*clause):
            if not any(x is True for x in clause):
                self.add(*(x for x in clause if x is not False))

        def branch(pos, masks):
            if not masks:
                return False
            if pos == width:
                return True
            low = []
            high = []
            for mask in masks:
                (high if mask & (1 << pos) else low).append(mask)
            lhs = branch(pos + 1, low)
            rhs = branch(pos + 1, high)
            if lhs == rhs:
                return lhs
            key = (pos, lhs, rhs)
            found = unique.get(key)
            if found is not None:
                return found
            z = self.var()
            x = sites[pos]
            # The asserted root only needs forward implications.
            add_simplified(-z, x, lhs)
            add_simplified(-z, -x, rhs)
            unique[key] = z
            return z

        add_simplified(branch(0, masks.tolist()))

    def write(self, p):
        with Path(p).open("w") as out:
            print(f"p cnf {self.n} {len(self.clauses)}", file=out)
            for row in self.clauses:
                print(*row, 0, file=out)


def cnf(args):
    n, k = args.n, args.k
    sites = set(range(1, n + 1))
    endpoints = {1, 2, n - 1, n}
    obj = CNF(n)
    for end in sorted(endpoints):
        obj.add(end)
    for ap in aps(n):
        obj.add(*(-x for x in ap if x not in endpoints))
    if args.bisect is not None:
        left_size = args.bisect
        mid = n // 2
        obj.interval(list(range(1, mid + 1)), left_size, left_size, endpoints)
        obj.interval(list(range(mid + 1, n + 1)), k - left_size, k - left_size, endpoints)
    if args.profile:
        if sum(args.profile) != k:
            raise ValueError("profile total")
        for r, count in enumerate(args.profile):
            fiber = sorted(x for x in sites if x % 5 == r)
            if args.bdd_min is not None and count >= args.bdd_min:
                obj.fiber_bdd(fiber, count, endpoints)
            else:
                obj.interval(fiber, count, count, endpoints)
    else:
        if args.bisect is None:
            obj.interval(sorted(sites), k, k, endpoints)
        if args.sparse:
            r, count = args.sparse
            obj.interval(sorted(x for x in sites if x % 5 == r), count, count, endpoints)
    for group, lower in constraints(n, k, args.mode):
        obj.interval(group, lower, len(group), endpoints)
    obj.write(args.output)


def witness(n, k, items, mode):
    chosen = set(items)
    assert len(items) == len(chosen) == k
    assert min(chosen) >= 1 and max(chosen) <= n
    assert {1, 2, n - 1, n} <= chosen
    assert all(not set(ap) <= chosen for ap in aps(n))
    assert all(len(set(group) & chosen) >= lower for group, lower in constraints(n, k, mode))
    p = Counter(x % 5 for x in chosen)
    return tuple(p[i] for i in range(5))


def check_witness(args):
    raw = Path(args.input).read_text()
    if args.format == "plain":
        vals = list(map(int, raw.split()))
    elif args.format == "cpp":
        vals = list(map(int, re.search(r"^witness (.+)$", raw, re.M)[1].split()))
    else:
        vals = [int(x) for line in raw.splitlines() if line.startswith("v ")
                for x in line.split()[1:] if 1 <= int(x) <= args.n]
    result = witness(args.n, args.k, vals, args.mode)
    if args.profile:
        assert result == tuple(args.profile)
    print(f"{args.input}: valid N={args.n} k={args.k} profile={result}")


def coverage(args):
    raw = Path(args.input).read_text()
    caps = (16, 17, 17, 16, 16)
    mirror = lambda p: (p[3], p[2], p[1], p[0], p[4])
    want = {p for p in product(*(range(cap + 1) for cap in caps))
            if sum(p) == 69 and p[args.r] == args.count and p[1] >= 2 and p[2] >= 2
            and (mirror(p)[args.r] != args.count or p <= mirror(p))}
    rows = re.findall(r"^profile ([\d ]+) \| .+? \| hits (\d+) \|", raw, re.M)
    done = [tuple(map(int, row.split())) for row, _ in rows]
    assert len(done) == len(set(done))
    assert set(done) <= want
    hits = sum(int(h) for _, h in rows)
    if not args.partial:
        assert set(done) == want
        assert f"summary profiles {len(done)}/{len(want)} | hits {hits}" in raw
    print(f"{args.input}: profiles verified {len(done)}/{len(want)}, hits={hits}")


def main():
    parser = argparse.ArgumentParser()
    sub = parser.add_subparsers(required=True)
    c = sub.add_parser("cnf")
    w = sub.add_parser("witness")
    for p in (c, w):
        p.add_argument("n", type=int)
        p.add_argument("k", type=int)
        p.add_argument("mode", choices=("plain", "windows"))
        p.add_argument("--profile", type=int, nargs=5)
    c.add_argument("output")
    c.add_argument("--sparse", type=int, nargs=2)
    c.add_argument("--bisect", type=int)
    c.add_argument("--bdd-min", type=int)
    c.set_defaults(run=cnf)
    w.add_argument("input")
    w.add_argument("--format", choices=("plain", "cpp", "sat"), default="plain")
    w.set_defaults(run=check_witness)
    v = sub.add_parser("coverage")
    v.add_argument("r", type=int)
    v.add_argument("count", type=int)
    v.add_argument("input")
    v.add_argument("--partial", action="store_true")
    v.set_defaults(run=coverage)
    args = parser.parse_args()
    args.run(args)


if __name__ == "__main__":
    main()
