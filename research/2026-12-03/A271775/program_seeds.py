"""Reproduce the two OEIS counting conventions at the seeds of the uniqueness theorem."""
from math import isqrt


def representations(n):
    """Use exactly the three integer loop bounds in the posted Mathematica code."""
    for z in range(isqrt(n // 4) + 1):
        for y in range(z, isqrt((n - z*z) // 2) + 1):
            for x in range(y, isqrt(n - y*y - z*z) + 1):
                w2 = n - x*x - y*y - z*z
                w = isqrt(w2)
                if w*w == w2 and isqrt(x-y)**2 == x-y:
                    yield x, y, z, w


def check(n):
    loop = set(representations(n))
    ordered = {p for p in loop if p[2] <= p[3]}
    extras = {(x, y, w, z) for x, y, z, w in ordered
              if z < w <= y and 4*w*w <= n}
    assert loop == ordered | extras and ordered.isdisjoint(extras)
    return len(ordered), len(loop)


if __name__ == "__main__":
    for n in (0, 3, 11, 47, 8, 24, 46, 56, 120, 248, 376, 632):
        counts = check(n)
        assert counts == (1, 2 if n in (46, 248, 376) else 1)
        print(n, *counts)
    assert check(7) == (2, 2)
