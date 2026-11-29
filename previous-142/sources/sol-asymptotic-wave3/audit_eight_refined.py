"""Exactly check the eight-sheet fourth-difference block and emit Lean data."""

from argparse import ArgumentParser
from fractions import Fraction as F
from itertools import product
from math import log
from pathlib import Path

from shifted_blocks import alternating_sheets, circuits, high_positions
from verify_candidates import half_open_polytope, successive_differences

UPPER = [256, 191, 191, 256, 179, 191, 191, 256]
DENOMINATOR = 768
DENSITY = F(sum(UPPER), 8 * DENOMINATOR)
WEIGHTS = (1, -1, -3, 3, 3, -3, -1, 1)


def dot(xs, ys):
    return sum(x*y for x, y in zip(xs, ys))


def certificate_rows():
    relations = list(circuits(8, 1))
    weights = [tuple(dict(rel).get(j, 0) for j in range(8)) for rel in relations]
    rows = []
    radius = None
    for h, first0 in product((1, -1), range(8)):
        row = []
        for first1, first2 in product(range(8), repeat=2):
            sheets = alternating_sheets(8, 8, h, (first0, first1, first2))
            high = high_positions(8, h)
            lo = [-(DENOMINATOR // 4)*bit for bit in high]
            hi = [UPPER[s]-(DENOMINATOR // 4)*bit for s, bit in zip(sheets, high)]
            bounds = [((1, j), hi[j], False) for j in range(8)]
            bounds += [((-1, -j), -lo[j], False) for j in range(8)]
            assert not half_open_polytope(2, bounds)
            best = F(0)
            index = None
            for i, w in enumerate(weights):
                assert sum(w) == dot(w, range(8)) == 0
                c = dot(w, (j*(j-1)//2 for j in range(8)))
                slack = sum(wj*(l if wj >= 0 else u) for wj, l, u in zip(w, lo, hi))
                if F(slack, abs(c)) > best:
                    best, index = F(slack, abs(c)), i
            assert index is not None
            row.append(index)
            if radius is None or best < radius:
                radius = best
        rows.append(row)
    return weights, rows, radius / DENOMINATOR


def modular_check(radius, start=49, stop=104):
    nonlifts = 0
    for p in range(start, stop + 1):
        pts = {x for x in range(p) if DENOMINATOR*((8*x) % p) < UPPER[8*x//p]*p}
        for a, b in product(pts, range(p)):
            seq = [(a+j*b) % p for j in range(3)]
            if all(x in pts for x in seq):
                assert not any(successive_differences([(8*x) % p for x in seq], 2))
        for a, b, c in product(pts, range(p), range(p)):
            seq = [(a+j*b+j*(j-1)//2*c) % p for j in range(8)]
            if not all(x in pts for x in seq):
                continue
            z = [(8*x) % p for x in seq]
            h = successive_differences(z, 3)
            if any(h):
                assert h in ((p,-p,p,-p,p),(-p,p,-p,p,-p))
                sgap = dot(WEIGHTS, (x*x for x in z))
                assert sgap > 48*radius**2*p*p
                nonlifts += 1
            else:
                assert dot(WEIGHTS, (x*x for x in z)) == 48*(z[2]-2*z[1]+z[0])**2
    print(f"all moduli {start}..{stop} verified, including {nonlifts} nonlifting sequences")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--lean-table", type=Path)
    args = parser.parse_args()
    weights, rows, radius = certificate_rows()
    print(f"1024 empty closed rational affine sections and exact Farkas separators, |c| > {radius}", flush=True)
    print(f"density={DENSITY}, fourth-difference gap > {48*radius**2}", flush=True)
    print(f"C8 = 3 (4 log(14/9) log({1/DENSITY}))^(1/3) = {3*(4*log(14/9)*log(1/DENSITY))**(1/3):.12f}", flush=True)
    if args.lean_table:
        def vertex_rows(values):
            return "\n".join(f"  | {i} => #[" + ", ".join(map(str, row)) + "]" for i,row in enumerate(values))
        lines = ("private def relations : Array (Array ℤ) := #[\n" +
                 ",\n".join("  #["+", ".join(map(str, w))+"]" for w in weights) + "\n]\n\n" +
                 "private def indices : ℕ → Array ℕ\n" + vertex_rows(rows) + "\n  | _ => #[]\n")
        args.lean_table.write_text(lines, encoding="utf-8")
    modular_check(radius)


if __name__ == "__main__":
    main()

