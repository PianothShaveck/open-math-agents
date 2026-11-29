"""Check a two-sheet cubic lift by exact Farkas circuits and finite fields."""

from fractions import Fraction as F
from itertools import product
from math import comb

from shifted_blocks import certificate
from verify_candidates import half_open_polytope, successive_differences


def audit():
    k = 9
    outcomes = set()
    for h, first in product((-1, 1), product(range(2), repeat=4)):
        # The sheet recurrence is b[j+4] = 1-b[j] mod 2.
        sheets = list(first)
        while len(sheets) < k:
            sheets.append(1-sheets[-4])
        high = [(j % 2 == 0) == (h == 1) for j in range(k)]
        limits = []
        for j, (sheet, hi) in enumerate(zip(sheets, high)):
            row = (1, j, comb(j, 2), comb(j, 3))
            limits += [(tuple(-v for v in row), 3*hi, False), (row, [4, 3][sheet]-3*hi, True)]
        assert not half_open_polytope(4, limits), (h, first, sheets)
        proof = certificate([0, 0], [4, 3], sheets, high, 3, 3)
        assert proof is not None, (h, first, sheets)
        outcomes.add(proof[0])
    print(f"cubic pure lift, k=9..16, Q=2, density={F(7,48)}")
    print(f"32 exact rational Farkas exclusions, {len(outcomes)} distinct relations")


def modular():
    for p in range(17, 58):
        pts = {x for x in range(p) if (6 if 2*x//p == 0 else 8)*((2*x)%p) < p}
        for a,b,c,d in product(pts,range(p),range(p),range(p)):
            x = [(a+j*b+comb(j,2)*c+comb(j,3)*d)%p for j in range(9)]
            if all(t in pts for t in x):
                assert not any(successive_differences([(2*t)%p for t in x], 4))
    print("cubic nine-term lift verified on all moduli 17..57")


if __name__ == "__main__":
    audit()
    modular()
