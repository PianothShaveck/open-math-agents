"""Exact affine-stage verification for the Rankin recurrence."""

from collections import Counter
from fractions import Fraction as F
from itertools import product


def clip(poly, a, b, c):
    if not poly:
        return []
    result = []
    x0, y0 = poly[-1]
    f0 = a*x0+b*y0-c
    for x1, y1 in poly:
        f1 = a*x1+b*y1-c
        if f0*f1 < 0:
            t = f0/(f0-f1)
            result.append((x0+t*(x1-x0), y0+t*(y1-y0)))
        if f1 <= 0:
            result.append((x1, y1))
        x0, y0, f0 = x1, y1, f1
    return result


def patterns(k, period, intervals):
    """Use exact vertices of the polygons of starting value and common step."""
    box = [(F(0), F(0)), (F(period), F(0)), (F(period), F(period)), (F(0), F(period))]

    def walk(j, poly, wraps, sheets):
        if j == k:
            yield wraps, sheets, poly
            return
        for wrap, b in product((0,) if j == 0 else (wraps[-1], wraps[-1]+1),
                               range(len(intervals))):
            lo, hi = intervals[b]
            lower = lo+wrap*period
            upper = hi+wrap*period
            new = clip(clip(poly, -1, -j, -lower), 1, j, upper)
            if not new or all(a+j*d == upper for a, d in new):
                continue
            if all(d == period for _, d in new):
                continue
            if any(all(a+i*d == intervals[s][1]+w*period for a,d in new)
                   for i, (w, s) in enumerate(zip(wraps, sheets))):
                continue
            yield from walk(j+1, new, wraps+(wrap,), sheets+(b,))

    yield from walk(0, box, (), ())


def affine(seq):
    return all(seq[j+2]-2*seq[j+1]+seq[j] == 0 for j in range(len(seq)-2))


def test(k, period, intervals):
    counts = Counter()
    for wraps, sheets, vertices in patterns(k, period, intervals):
        lifts = affine(tuple(2*m+b for m, b in zip(wraps, sheets)))
        counts[lifts] += 1
        if not lifts:
            assert k == 5 and period == 30
            def z(pt, j):
                a, d = pt
                return a+j*d-period*wraps[j]-(period//2)*sheets[j]
            lower = max(min(z(pt,j) for pt in vertices) for j in (0,4))
            upper = max(z(pt,2) for pt in vertices)
            assert lower >= 9 and 0 <= upper <= 5 and lower**2-2*upper**2 >= 31
    density = sum(F(u-l, period) for l,u in intervals)
    for p in range(49, 105):
        points = {v for v in range(p) if any(l*p <= period*v < u*p for l,u in intervals)}
        for a,d in product(points, range(p)):
            progression = [(a+j*d) % p for j in range(k)]
            if all(v in points for v in progression):
                residue = [(period*v) % (period*p//2) for v in progression]
                assert affine(residue) or (k == 5 and period == 30 and
                    residue[0]**2+residue[4]**2-2*residue[2]**2 >= 31*p*p)
    print(f"k={k} density={density} exact polytope types={dict(counts)} and all moduli 49..104")


if __name__ == "__main__":
    for k in (5,6):
        test(k, 30, [(7,15),(19,29)])
    for k in (7,8):
        test(k, 28, [(0,9),(16,25)])

