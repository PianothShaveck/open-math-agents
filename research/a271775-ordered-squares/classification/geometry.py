"""Verify the rotation bounds used by classify.cpp using exact integers.

Each closed triangle has a single signed pair of linear inequalities per
admissibility mask. Subdivision covers the entire normalized triangle.
"""

from itertools import product
from math import isqrt


FACES = (
    ((1, 0, 0), (1, 1, 0), (1, 1, 1)),
    ((0, 1, 0), (1, 1, 0), (1, 1, 1)),
    ((0, 1, 0), (0, 1, 1), (1, 1, 1)),
)


def dot(u, v):
    return sum(x * y for x, y in zip(u, v))


def matrices(q):
    seen = set()
    for divisor in range(1, q + 1):
        if q % divisor:
            continue
        scale = q // divisor
        root = isqrt(divisor)
        for a, b, c in product(range(-root, root + 1), repeat=3):
            rest = divisor - a * a - b * b - c * c
            if rest < 0:
                continue
            d0 = isqrt(rest)
            if d0 * d0 != rest:
                continue
            for d in {d0, -d0}:
                matrix = (
                    (divisor - 2*(c*c+d*d), 2*(b*c-a*d), 2*(b*d+a*c)),
                    (2*(b*c+a*d), divisor - 2*(b*b+d*d), 2*(c*d-a*b)),
                    (2*(b*d-a*c), 2*(c*d+a*b), divisor - 2*(b*b+c*c)),
                )
                # Row signs do not affect orthogonality or admissibility.
                signed = tuple(
                    tuple(scale * x if next(y for y in row if y) > 0 else -scale * x
                          for x in row)
                    for row in matrix
                )
                seen.add(signed)
    for matrix in seen:
        cols = tuple(zip(*matrix))
        for i, j in product(range(3), repeat=2):
            if dot(cols[i], cols[j]) != (q * q if i == j else 0):
                raise ValueError("matrix is not a scaled orthogonal matrix")
            if matrix[i][j] % 2 != (i == j):
                raise ValueError("matrix does not preserve coordinate parities")
    return sorted(seen)


def residue_masks(mats, p, include_zero=False):
    minus_squares = {(-a * a) % p for a in range(1, p)}
    if include_zero:
        minus_squares.add(0)
    reps = tuple(
        v for v in product(range(p), repeat=3)
        if dot(v, v) % p in minus_squares
        and (next((a for a in v if a), 0) == 1 or v == (0, 0, 0))
    )
    masks = tuple(
        sum(1 << i for i, m in enumerate(mats) if all(dot(row, v) % p == 0 for row in m))
        for v in reps
    )
    return masks


def subdivide(tri):
    def add(a, b):
        return tuple(x + y for x, y in zip(a, b))
    mid = [add(tri[(i+1) % 3], tri[(i+2) % 3]) for i in range(3)]
    return [(add(tri[i], tri[i]), mid[(i+1) % 3], mid[(i+2) % 3])
            for i in range(3)] + [tuple(mid)]


def works(matrix, tri, q, coefficient, euclidean):
    image = tuple(tuple(dot(row, v) for row in matrix) for v in tri)
    targets = tuple(q * q * dot(v, v) if euclidean else q * max(v) for v in tri)
    for s, t in product((-1, 1), repeat=2):
        margins = [coefficient * (s*x - abs(y + t*z)) for x, y, z in image]
        if euclidean:
            okay = all(m >= 0 and m*m >= target for m, target in zip(margins, targets))
        else:
            okay = all(m >= target for m, target in zip(margins, targets))
        if okay:
            return True
    return False


def verify(q, mats, allowed, faces, coefficient, euclidean=False):
    def visit(tri, depth):
        good = sum(
            1 << i for i, m in enumerate(mats)
            if works(m, tri, q, coefficient, euclidean)
        )
        if all(good & mask for mask in allowed):
            return 1, depth
        if depth == 7:
            raise ValueError(f"uncovered triangle for q={q}: {tri}")
        statistics = [visit(child, depth + 1) for child in subdivide(tri)]
        return sum(n for n, _ in statistics), max(d for _, d in statistics)

    counts = [visit(face, 0) for face in faces]
    return sum(n for n, _ in counts), max(d for _, d in counts)


def main():
    q231 = matrices(231)
    a3, a7, a11 = [residue_masks(q231, p) for p in (3, 7, 11)]
    joint = tuple(m3 & m7 & m11 for m3, m7, m11 in product(a3, a7, a11))
    print("q=231 modular:", len(q231), "matrices,", len(joint), "residue classes,",
          verify(231, q231, joint, FACES, 5), "triangles and max depth")

    q9 = matrices(9)
    print("q=9 free:", len(q9), "matrices,",
          verify(9, q9, ((1 << len(q9)) - 1,), FACES, 3, euclidean=True),
          "triangles and max depth")

    q7 = sorted({(m[i], m[(i+1) % 3], m[(i+2) % 3])
                 for m in matrices(7) for i in range(3)})
    admissible = residue_masks(q7, 7, include_zero=True)
    print("q=7 modular with row permutations:", len(q7), "matrices,",
          len(admissible), "residue classes,",
          verify(7, q7, admissible, FACES[:1], 5, euclidean=True),
          "triangles and max depth")


if __name__ == "__main__":
    main()
