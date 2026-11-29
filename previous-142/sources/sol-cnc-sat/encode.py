import argparse
import itertools
import json
import re
from pathlib import Path

BASE = {23: 16, 48: 32, 75: 48, 100: 64, 101: 64}
RESIDUE_MIN = (7, 9, 9, 7, 7)


def neg(x):
    return not x if type(x) is bool else -x


class Formula:
    def __init__(self, n, witness):
        self.nvars = n
        self.clauses = []
        self.witness = None if witness is None else [False] + [
            x in witness for x in range(1, n + 1)]

    def val(self, x):
        return x if type(x) is bool else self.witness[abs(x)] == (x > 0)

    def var(self, value):
        self.nvars += 1
        if self.witness is not None:
            self.witness.append(value)
        return self.nvars

    def add(self, *lits):
        clause = set()
        for lit in lits:
            if lit is True or neg(lit) in clause and lit is not False:
                return
            if lit is not False:
                clause.add(lit)
        kept = tuple(dict.fromkeys(x for x in lits if x is not False))
        if self.witness is not None and not any(map(self.val, kept)):
            raise ValueError(f"witness violates clause {len(self.clauses)+1}: {kept}")
        self.clauses.append(kept)

    def imply(self, a, b):
        self.add(neg(a), b)

    def counter(self, lits, low=None, high=None):
        """Rows represent exact prefix thresholds, with proven constants substituted."""
        n = len(lits)
        low = [0] * (n + 1) if low is None else low
        high = list(range(n + 1)) if high is None else high
        if any(a > b for a, b in zip(low, high)):
            self.add()
            return lambda i, j: False
        rows = [{}]
        value = 0
        for i, x in enumerate(lits, 1):
            value += self.val(x) if self.witness is not None else 0
            rows.append({j: self.var(value >= j) for j in range(low[i]+1, high[i]+1)})

        def at(i, j):
            if j <= low[i]:
                return True
            if j > high[i]:
                return False
            return rows[i][j]

        for i, x in enumerate(lits, 1):
            for j in range(max(1, low[i]), min(i, high[i]+1) + 1):
                p, q, t = at(i-1, j), at(i-1, j-1), at(i, j)
                self.add(neg(p), t)
                self.add(neg(x), neg(q), t)
                self.add(neg(t), q)
                self.add(neg(t), x, p)
        return at

    def range_count(self, lits, low=0, high=None):
        n = len(lits)
        high = n if high is None else high
        if low > high or low > n or high < 0:
            self.add()
            return
        if low <= 0 and high >= n:
            return
        # Counting the complement when it has the narrower active prefix band.
        if n - high < low:
            lits, low, high = list(map(neg, lits)), n - high, n - low
        lower = [max(0, low - (n - i)) for i in range(n + 1)]
        upper = [min(i, high) for i in range(n + 1)]
        self.counter(lits, lower, upper)

    def at_least_small(self, lits, k):
        if k <= 0:
            return
        if k > len(lits):
            self.add()
            return
        for subset in itertools.combinations(lits, len(lits) - k + 1):
            self.add(*subset)

    def write(self, tag):
        with open(tag + ".cnf", "w") as f:
            print(f"p cnf {self.nvars} {len(self.clauses)}", file=f)
            for clause in self.clauses:
                print(*clause, 0, file=f)
        if self.witness is not None:
            with open(tag + ".model", "w") as f:
                print("v", *(i if x else -i for i, x in enumerate(self.witness) if i), 0, file=f)


def upper_table(n, bounds):
    upper = [min([i] + [cap for length, cap in bounds.items() if length >= i])
             for i in range(n + 1)]
    for i in range(1, n + 1):
        upper[i] = min([upper[i]] + [
            upper[j] + upper[i-j] for j in range(1, i//2 + 1)])
    return upper


def add_ap(f, n):
    for a in range(1, n+1):
        for d in range(1, (n-a)//4+1):
            f.add(*[-(a+i*d) for i in range(5)])


def add_lex(f, n):
    equal = True
    for a in range(1, n//2+1):
        b = n+1-a
        f.add(neg(equal), a, -b)
        if a < n//2:
            t = f.var(f.val(equal) and f.val(a) == f.val(b) if f.witness is not None else False)
            f.add(-t, equal)
            f.add(-t, -a, b)
            f.add(-t, a, -b)
            f.add(neg(equal), -a, -b, t)
            f.add(neg(equal), a, b, t)
            equal = t


def interval_counter(f, lits, min_total, max_total, upper, internal, exact=True, reverse=False):
    lits = lits[::-1] if reverse else lits
    n = len(lits)
    lo = [max(0, min_total - upper[n-i]) for i in range(n+1)]
    hi = [min(max_total, upper[i]) for i in range(n+1)]
    count = f.counter(lits, lo, hi)
    if not internal:
        return
    for length in range(1, n):
        cap = upper[length]
        if cap == length:
            continue
        for start in range(1, n-length):
            end = start + length
            if hi[end] - lo[start] <= cap or hi[n] <= cap:
                continue
            for j in range(lo[start] + cap + 1, min(hi[end], hi[start]+cap+1)+1):
                f.imply(count(end, j), count(start, j-cap))
            # The thresholds already imply every short complement; direct
            # clauses propagate on the original variables immediately.
            if exact and n-length <= 14 and min_total-cap > 0:
                complement = lits[:start] + lits[end:]
                need = min_total-cap
                if need <= len(complement):
                    combinations = len(complement) - need + 1
                    if combinations in (1, len(complement)) or len(complement) <= 7:
                        f.at_least_small(complement, need)
                    else:
                        f.range_count(complement, need)


def paired(f, n, k, mid, zmax, zexact, empty, group, maximal_z1=False):
    center = (n+1)//2
    assert n % 2
    if mid is not None:
        f.add(center if mid else -center)
    both, single, none = {}, {}, {}
    for r in range(1, center):
        a, b = center-r, center+r
        va, vb = (f.val(a), f.val(b)) if f.witness is not None else (False, False)
        p = both[r] = f.var(va and vb)
        q = single[r] = f.var(va != vb)
        e = none[r] = f.var(not (va or vb))
        f.add(-p, a); f.add(-p, b); f.add(p, -a, -b)
        f.add(q, -a, b); f.add(q, a, -b); f.add(-q, a, b); f.add(-q, -a, -b)
        f.add(-e, -a); f.add(-e, -b); f.add(e, a, b)
        f.add(p, q, e); f.add(-p, -q); f.add(-p, -e); f.add(-q, -e)
    seen = set()
    for a in range(1, n+1):
        for d in range(1, (n-a)//4+1):
            distances = {abs(a+i*d-center) for i in range(5)}
            clause = tuple(-both[r] if r else -center for r in sorted(distances))
            if clause not in seen:
                f.add(*clause)
                seen.add(clause)

    def chain(r):
        root = r
        for p in group:
            while root % p == 0:
                root //= p
        return root, r

    if maximal_z1:
        assert (n, k, mid, zexact) == (117, 69, 0, 1)
        # Adjoining the missing mirror produces a 70-set. An AP in that
        # union must use both the singleton and its mirror, or it would
        # already occur in one of the two reflected 69-sets.
        for r, q in single.items():
            alternatives = []
            if 5*r <= 58:
                alternatives.append((both[3*r], both[5*r]))
            if r % 3 == 0 and 5*(r//3) <= 58:
                alternatives.append((both[r//3], both[5*(r//3)]))
            for blockers in itertools.product(*alternatives):
                f.add(-q, *blockers)

    order = sorted(both, key=chain)
    ps = [both[r] for r in order]
    qs = [single[r] for r in order]
    es = [none[r] for r in order]
    if zexact is not None:
        f.range_count(qs, zexact, zexact)
        if mid is not None:
            delta = k - zexact - mid
            if delta % 2:
                f.add()
            else:
                f.range_count(ps, delta//2, delta//2)
                f.range_count(es, len(es)-delta//2-zexact, len(es)-delta//2-zexact)
    elif zmax is not None:
        f.range_count(qs, 0, zmax)
        possible = zmax - ((zmax-k+mid) % 2) if mid is not None else zmax
        f.range_count(ps, max(0, (k-possible-(mid if mid is not None else 1)+1)//2))
    if empty is not None:
        f.range_count(es, empty, empty)
        if mid is not None:
            # k = pair count - empty + both + center.
            target = k - len(es) + empty - mid
            f.range_count(ps, target, target)
            f.range_count(qs, len(es)-empty-target, len(es)-empty-target)


def find_witness(args):
    if args.witness is None:
        return None
    path = Path(args.witness)
    if path.name == "published-witnesses.txt":
        match = re.search(rf"^a\({args.n}\)=[0-9]+ from \{{([0-9,]+)\}}", path.read_text(), re.M)
        values = list(map(int, match[1].split(",")))
    else:
        values = list(map(int, path.read_text().split()))
    witness = set(values)
    assert len(values) == len(witness) == args.k and all(1 <= x <= args.n for x in witness)
    assert not any((a+c) % 2 == 0 and
                   {a+(c-a)*j//4 for j in range(5)} <= witness
                   for a in witness for c in witness if c > a and (c-a) % 4 == 0)
    if args.lex and tuple(x in witness for x in range(1,args.n+1)) < tuple(
        x in witness for x in range(args.n,0,-1)
    ):
        witness = {args.n+1-x for x in witness}
    if args.residue_sym and args.n == 117:
        if sum(x%5 == 0 for x in witness) < sum(x%5 == 3 for x in witness):
            witness = {args.n+1-x for x in witness}
    return witness


def build(args):
    n,k = args.n,args.k
    witness = find_witness(args)
    f = Formula(n, witness)
    add_ap(f, n)
    if args.lex:
        add_lex(f, n)
    bounds = {length: cap for length, cap in BASE.items() if length < n}
    for length, cap in args.bound:
        bounds[length] = cap
    if args.published:
        published = (map(int, line.split()) for line in
                     Path("../b003004.txt").read_text().splitlines() if line[0:1].isdigit())
        bounds.update({length: cap for length,cap in published if length < n})
    upper = upper_table(n, bounds)
    interval_counter(f, list(range(1,n+1)), k, k, upper,
                     not args.prefix_only, reverse=args.reverse)
    for stride in args.strides:
        groups = [list(range(start,n+1,stride)) for start in range(1,stride+1)]
        caps = [upper[len(g)] for g in groups]
        if args.published and n == 117 and stride == 2:
            caps = [min(caps[0], 39), min(caps[1], 38)]
        for group, cap in zip(groups, caps):
            lo = max(0, k-sum(caps)+cap)
            if n == 117 and k == 69 and args.published and stride == 5:
                lo = max(lo, RESIDUE_MIN[group[0]%5])
            if stride == 2 and (group == groups[0] and args.odd is not None
                                or group == groups[1] and args.even is not None):
                target = args.odd if group == groups[0] else args.even
                lo, cap = max(lo,target), min(cap,target)
            if args.stride_windows:
                interval_counter(f, group, lo, cap, upper, True, exact=False)
            else:
                f.range_count(group, lo, cap)
    if args.profile is not None:
        for residue, target in enumerate(args.profile):
            group = [x for x in range(1, n+1) if x % 5 == residue]
            f.range_count(group, target, target)
    if args.residue_sym:
        assert not args.lex and n == 117
        # Compare c0 and c3 via the equivalent inequality c0 + (23-c3) >= 23.
        f.range_count(list(range(5, n+1, 5))+[-x for x in range(3,n+1,5)], 23)
    if any(x is not None for x in (args.mid, args.zmax, args.zexact, args.empty)):
        paired(f, n, k, args.mid, args.zmax, args.zexact, args.empty, args.chain,
               args.maximal_z1)
    f.write(args.tag)
    Path(args.tag+".json").write_text(json.dumps(vars(args) | {"used_bounds":bounds}, indent=2)+"\n")
    print(f"{args.tag}: {f.nvars} variables, {len(f.clauses)} clauses; witness checked={witness is not None}")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("n", type=int)
    parser.add_argument("k", type=int)
    parser.add_argument("tag")
    parser.add_argument("--bound", type=lambda s: tuple(map(int,s.split(":"))), action="append", default=[])
    parser.add_argument("--witness")
    parser.add_argument("--published", action="store_true")
    parser.add_argument("--prefix-only", action="store_true")
    parser.add_argument("--reverse", action="store_true")
    parser.add_argument("--lex", action="store_true")
    parser.add_argument("--residue-sym", action="store_true")
    parser.add_argument("--strides", type=int, nargs="*", default=[])
    parser.add_argument("--stride-windows", action="store_true")
    parser.add_argument("--mid", type=int, choices=[0,1])
    parser.add_argument("--zmax", type=int)
    parser.add_argument("--zexact", type=int)
    parser.add_argument("--empty", type=int)
    parser.add_argument("--profile", type=int, nargs=5, metavar="COUNT")
    parser.add_argument("--odd", type=int)
    parser.add_argument("--even", type=int)
    parser.add_argument("--maximal-z1", action="store_true")
    parser.add_argument("--chain", type=int, nargs="*", default=[3,5])
    args = parser.parse_args()
    if args.maximal_z1 and (not args.published or (args.n,args.k,args.mid,args.zexact) != (117,69,0,1)):
        parser.error("--maximal-z1 requires the published bounds and 117, 69, midpoint 0, Z = 1")
    if any(d < 1 for d in args.strides) or any(p < 2 for p in args.chain):
        parser.error("strides must be positive and chain factors must be at least 2")
    if args.profile is not None:
        if min(args.profile) < 0 or sum(args.profile) != args.k:
            parser.error("the five residue counts must be nonnegative and sum to k")
        if args.lex and any(args.profile[r] != args.profile[(args.n+1-r) % 5] for r in range(5)):
            parser.error("reflection must preserve the profile when --lex is enabled")
    build(args)


if __name__ == "__main__":
    main()
