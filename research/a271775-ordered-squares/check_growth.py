"""Exact small checks on the ternary substitution and 2-adic identities."""
from fractions import Fraction
from math import isqrt, prod


def moment(*exponents):
    numerator = prod(prod(range(1, 2 * a, 2)) for a in exponents)
    denominator = prod(range(1, 2 * sum(exponents) + 2, 2))
    return Fraction(numerator, denominator)


def quadruple_counts(limit):
    counts = [[0] * (limit + 1) for _ in range(2)]
    for x in range(isqrt(limit) + 1):
        for y in range(min(x, isqrt(limit - x*x)) + 1):
            js = [j for j in (1, 2) if j * isqrt((x-y)//j)**2 == x-y]
            if not js:
                continue
            rest = limit - x*x - y*y
            for z in range(min(y, isqrt(rest//2)) + 1):
                subtotal = limit - rest + z*z
                for w in range(z, isqrt(limit - subtotal) + 1):
                    for j in js:
                        counts[j-1][subtotal + w*w] += 1
    return counts


def triple_counts(limit):
    counts = [[0] * (limit + 1) for _ in range(2)]
    for j in (1, 2):
        for d in range(isqrt(isqrt(limit)//j) + 1):
            gap = j*d*d
            for a in range(gap, isqrt(2*limit - gap*gap) + 1, 2):
                rest = 2*limit - a*a - gap*gap
                for b in range(isqrt(rest) + 1):
                    low_c = max(0, b - (a - gap))
                    low_c += (b-low_c) % 2
                    for c in range(low_c, min(b, isqrt(rest-b*b)) + 1, 2):
                        n = (a*a + b*b + c*c + gap*gap)//2
                        counts[j-1][n] += 1
    return counts


def main():
    mean = moment(1, 1, 1) * Fraction(21, 22) - 6 * moment(3, 1, 1)
    assert mean == Fraction(1, 2310)
    limit = 12000
    square, twice = quadruple_counts(limit)
    assert [square, twice] == triple_counts(limit)
    assert square[:16] == [1, 2, 2, 1, 2, 2, 2, 2, 1, 3, 3, 1, 2, 2, 2, 2]
    assert square[46] == square[248] == square[376] == 1
    for m in range(1, limit//4 + 1):
        assert square[4*m] >= twice[m] and twice[4*m] >= square[m]
        if m % 2 == 0:
            assert square[4*m] == twice[m] and twice[4*m] == square[m]
            if 16*m <= limit:
                assert square[16*m] == square[m] and twice[16*m] == twice[m]
    print(f"Two independent counts agree for both gap types, 0 <= n <= {limit}.")
    print(f"Even rescaling equalities checked through norm {limit}.")
    print(f"Spherical mean = {mean}.")


if __name__ == "__main__":
    main()
