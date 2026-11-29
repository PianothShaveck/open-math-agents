"""Independently verify the two rational blocks using exact polytope vertices."""

from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product


def dot(left, right):
    return sum(u*v for u, v in zip(left, right))


def solve(rows, limits):
    """Solve a square rational system, or return None if singular."""
    matrix = [[F(x) for x in row] + [F(limit)] for row, limit in zip(rows, limits)]
    n = len(matrix)
    for i in range(n):
        pivot = next((j for j in range(i, n) if matrix[j][i]), None)
        if pivot is None:
            return None
        matrix[i], matrix[pivot] = matrix[pivot], matrix[i]
        matrix[i] = [x / matrix[i][i] for x in matrix[i]]
        for j in range(n):
            if j != i and matrix[j][i]:
                factor = matrix[j][i]
                matrix[j] = [x-factor*y for x, y in zip(matrix[j], matrix[i])]
    return tuple(row[-1] for row in matrix)


def half_open_polytope(dimension, constraints):
    """Test a bounded half-open polytope by its closed vertices and strict faces."""
    vertices = set()
    for active in combinations(constraints, dimension):
        point = solve([row for row, _, _ in active], [rhs for _, rhs, _ in active])
        if point is not None and all(dot(row, point) <= rhs for row, rhs, _ in constraints):
            vertices.add(point)
    admissible = bool(vertices) and all(
        any(dot(row, point) < rhs for point in vertices)
        for row, rhs, strict in constraints if strict
    )
    return vertices if admissible else set()


def successive_differences(seq, order):
    for _ in range(order):
        seq = tuple(y-x for x, y in zip(seq, seq[1:]))
    return seq


def verify_affine():
    # The scaled points 30*x_j have representatives a+j*d-30*m_j.
    lower, upper = (7, 19), (15, 29)
    hit = Counter()
    for sheets in product(range(2), repeat=5):
        for tails in product(*(range(j+1) for j in range(1, 5))):
            wraps = (0,) + tails
            if any(q-p not in (0, 1) for p, q in zip(wraps, wraps[1:])):
                continue
            bounds = [((0, -1), 0, False), ((0, 1), 30, True)]
            for j, b in enumerate(sheets):
                bounds += [((-1, -j), -30*wraps[j]-lower[b], False),
                           ((1, j), 30*wraps[j]+upper[b], True)]
            vertices = half_open_polytope(2, bounds)
            if not vertices:
                continue
            w_x = -(wraps[0]-2*wraps[2]+wraps[4])
            lifts = not any(successive_differences(
                tuple(2*m+b for m, b in zip(wraps, sheets)), 2))
            assert w_x == 0
            if not lifts:
                def residue(point, j):
                    a, d = point
                    return a+j*d-30*wraps[j]-15*sheets[j]

                endpoint_floor = max(min(residue(point, j) for point in vertices)
                                     for j in (0, 4))
                center_ceiling = max(residue(point, 2) for point in vertices)
                assert endpoint_floor >= 9 and 0 <= center_ceiling <= 5
                assert endpoint_floor**2-2*center_ceiling**2 >= 31
                print("nonlifting pattern and closed vertices:", wraps, sheets, sorted(vertices))
            hit[w_x, lifts] += 1
    print("five-term real affine polytope types:", dict(sorted(hit.items())))
    print("every nonlift has unscaled midpoint gap at least 31/225")
    assert sum(hit.values()) > 0
    assert F(15-7+29-19, 30) == F(3, 5) > F(7, 12)


def verify_quadratic():
    # Use 12*z_j for a rational vertex test. Its third difference is 12*h_j.
    # The width z<1/3 forces adjacent integral defects to be opposite:
    # (T+1)(T-1)^3 = T^4-2T^3+2T-1 has positive mass 3.
    phase_count = Counter()
    for h0 in (-1, 1):
        defects = tuple(h0*(-1)**j for j in range(5))
        for first_sheets in product(range(4), repeat=3):
            sheets = list(first_sheets)
            offsets = [0, 0, 0]
            for h in defects:
                sheets.append((3*sheets[-1]-3*sheets[-2]+sheets[-3]-h) % 4)
                offsets.append(3*offsets[-1]-3*offsets[-2]+offsets[-3]+12*h)
            bounds = []
            for j, (b, s) in enumerate(zip(sheets, offsets)):
                weights = (1, j, j*(j-1)//2)
                bounds += [(tuple(-w for w in weights), s, False),
                           (weights, (4 if b == 0 else 3)-s, True)]
            assert not half_open_polytope(3, bounds), (sheets, offsets)
            phase_count[h0] += 1
    print("eight-term quadratic polytope exclusions:", dict(sorted(phase_count.items())))
    assert (F(1, 3)+3*F(1, 4))/4 == F(13, 48) > F(19, 72)


if __name__ == "__main__":
    verify_affine()
    verify_quadratic()

