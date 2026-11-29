#!/usr/bin/env python3
"""Exact two-sheet affine lift search by eliminating the initial point."""

from fractions import Fraction
from itertools import product
from pathlib import Path


def nonlifting_path(k, denominator, widths, offset):
    starts = (0, offset)
    lower = lambda c: denominator//2*c + starts[c % 2]
    upper = lambda c: lower(c) + widths[c % 2]

    def descend(path, lo, hi):
        j = len(path)
        if j == k:
            return path if len({b-a for a, b in zip(path, path[1:])}) > 1 else None
        for increment in range(3):
            c = path[-1] + increment
            cl, cu = lower(c), upper(c)
            low, high = lo, hi
            for i, a in enumerate(path):
                if (cl-upper(a))*low[1] > (j-i)*low[0]:
                    low = (cl-upper(a), j-i)
                if (cu-lower(a))*high[1] < (j-i)*high[0]:
                    high = (cu-lower(a), j-i)
                if low[0]*high[1] >= high[0]*low[1]:
                    break
            else:
                counterexample = descend(path+(c,), low, high)
                if counterexample is not None:
                    return counterexample
        return None

    return next((path for c in (0, 1)
                 if (path := descend((c,), (0, 1), (denominator, 1))) is not None), None)


def modular_audit(first, last):
    retained = 0
    rows = []
    for m in range(first, last+1):
        subtotal = 0
        allowed = {a for a in range(m) if 0 <= 12*a < 4*m or 7*m <= 12*a < 11*m}
        for a, e in product(allowed, range(m)):
            seq = [(a+j*e) % m for j in range(9)]
            if all(b in allowed for b in seq):
                retained += 1
                subtotal += 1
                residues = [2*b % m for b in seq]
                assert all(x-2*y+z == 0 for x,y,z in zip(residues,residues[1:],residues[2:]))
        rows.append(f"modulus={m} allowed={len(allowed)} admissible={subtotal}")
    Path("affine-moduli.log").write_text(
        "Q=2 density=2/3 intervals=[0,1/3) and [7/12,11/12)\n"
        + "\n".join(rows) + f"\ntotal admissible={retained}\n", encoding="utf-8")
    print(f"affine density=2/3, full audit of moduli {first}..{last}, "
          f"{retained} admissible nine-term sequences")


if __name__ == "__main__":
    for k in (7, 8, 9, 10):
        for d in (28, 42, 56, 72, 96):
            best = Fraction(9, 14)
            count = 0
            example = None
            for w in range(d//2, 0, -1):
                if Fraction(2*w, d) <= best:
                    break
                for off in range(d//2-w+1):
                    count += 1
                    if nonlifting_path(k, d, (w, w), off) is None:
                        best, example = Fraction(2*w, d), (w, off)
                        break
            print(f"pure affine k={k} equal widths grid denominator={d}: checked={count}, "
                  f"density={best}, widths/offset={example}", flush=True)
    modular_audit(17, 104)
