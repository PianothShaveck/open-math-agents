#!/usr/bin/env python3
"""Explore auxiliary polynomials for the Pascal collision of type (4,0,1)."""
from fractions import Fraction
import math
import sympy as sp

D = 25
t, x, h, m, z, y = sp.symbols("t x h m z y")
f = sp.Poly(
    math.prod(x + i * t for i in range(5))
    - math.prod(2 * x - 1 + i * t for i in range(9, 13)), x, t
)


def coeffs(p):
    p = sp.Poly(p, t)
    return [Fraction(p.nth(i)) for i in range(D)]


def mul(a, b):
    return [
        sum(a[j] * b[i-j] for j in range(i+1) if a[j] != 0 and b[i-j] != 0)
        for i in range(D)
    ]


def add(a, b):
    return [u + v for u, v in zip(a, b)]


coeff = [
    coeffs(sum(f.coeff_monomial(x**j * t**i) * t**i for i in range(D)))
    for j in range(6)
]


def horner(a):
    result = coeff[-1]
    for term in reversed(coeff[:-1]):
        result = add(term, mul(a, result))
    return result


root = [Fraction(1)] + [Fraction(0)] * (D - 1)
for i in range(1, D):
    root[i] = horner(root)[i] / 3
assert not any(horner(root))

g = [None] * 5
g[4] = coeff[5]
for j in reversed(range(4)):
    g[j] = add(coeff[j+1], mul(root, g[j+1]))


def coefficient(j, power, a):
    return sum(
        aa * g[j][jj + 4 - j - power]
        for jj, aa in enumerate(a)
        if 0 <= jj+4-j-power < D
    )


def auxiliary():
    for degree in range(9):
        support = [
            (j, e) for j in range(4) for e in range(-j, 0)
        ]
        matrix = sp.Matrix([
            [coefficient(j, e, [0] * k + [1]) for k in range(degree+1)]
            for j, e in support
        ])
        for vec in matrix.nullspace():
            a = [Fraction(q) for q in vec]
            scale = math.lcm(*(coefficient(j, e, a).denominator
                               for j in range(5)
                               for e in range(degree+5-j)))
            a = [q * scale for q in a]
            p = sp.Add(*(int(coefficient(j, e, a)) * h**e * m**j
                         for j in range(5)
                         for e in range(degree+5-j)))
            return degree, a, p
    raise ArithmeticError("no auxiliary polynomial found")


START = 1000
T_MAX = Fraction(1, START)


def abs_bound(expr, zero_order=0):
    p = sp.Poly(expr, t)
    if any(p.nth(i) for i in range(zero_order)):
        raise ArithmeticError(f"claimed order {zero_order} exceeds vanishing order")
    return sum(abs(Fraction(c)) * T_MAX**(i-zero_order) for (i,), c in p.terms()
               if c)


def runge_bound():
    degree, a, p = auxiliary()
    total = degree + 4
    approx = sum(sp.Rational(root[i]) * t**i for i in range(total+1))
    assert abs_bound(approx) < 2
    q = sp.Poly(f.as_expr() - f.as_expr().subs(x, approx), x).exquo(
        sp.Poly(x-approx, x)
    )
    a_scaled = sum(sp.Rational(c) * t**(degree-i) for i, c in enumerate(a))
    p_scaled = sp.Poly(sum(c * t**(total-i-j) * x**j
                           for (i, j), c in sp.Poly(p, h, m).terms()), x)
    rem = p_scaled - sp.Poly(a_scaled, x) * q
    bound = abs_bound(a_scaled) * abs_bound(f.as_expr().subs(x, approx), total+1)
    bound += sum(16**j * abs_bound(rem.nth(j), total+1) for j in range(4))
    assert rem.degree() <= 3

    f_unscaled = sp.Poly(math.prod(m+i for i in range(5))
                         - h * math.prod(2*m-h+i for i in range(9, 13)), m)
    resultant = sp.Poly(sp.resultant(f_unscaled, sp.Poly(p, m)), h)
    assert resultant
    resultant_bound = 1 + max(abs(Fraction(c) / Fraction(resultant.LC()))
                              for c in resultant.all_coeffs())
    cutoff = math.ceil(max(bound, resultant_bound))
    return cutoff, degree, a, p, bound, resultant


def interval(poly, bounds):
    """Bound a polynomial on a box with nonnegative coordinates."""
    low, high = Fraction(0), Fraction(0)
    for exps, coeff in poly.terms():
        term_lo = Fraction(coeff) * math.prod(p**k for (p, _), k in zip(bounds, exps))
        term_hi = Fraction(coeff) * math.prod(q**k for (_, q), k in zip(bounds, exps))
        low += min(term_lo, term_hi)
        high += max(term_lo, term_hi)
    return low, high


def bisect_alpha(bits):
    leading = f.as_expr().subs(t, 0)
    fun = sp.lambdify(x, leading, modules=[])
    lo, hi = Fraction(13), Fraction(15)
    assert fun(lo) < 0 < fun(hi)
    for _ in range(bits):
        middle = (lo + hi) / 2
        if fun(middle) < 0:
            lo = middle
        else:
            hi = middle
    return lo, hi


def shell_parameters(limit):
    alpha = bisect_alpha(3 * limit.bit_length() + 20)
    slope = interval(sp.Poly(f.as_expr().diff(x).subs(t, 0), x), [alpha])
    rise = interval(sp.Poly(-f.as_expr().diff(t).subs(t, 0), x), [alpha])
    assert slope[0] > 0 and rise[0] > 0
    beta = (rise[0] / slope[1], rise[1] / slope[0])
    assert 13 < alpha[0] <= alpha[1] < 15 and 0 < beta[0] <= beta[1] < 20
    shifted = sp.Poly(f.as_expr().subs(x, y + z * t), t)
    first = sp.Poly(shifted.nth(1) -
                    (z*f.as_expr().diff(x).subs(t, 0)+f.as_expr().diff(t).subs(t, 0))
                    .subs(x, y), y, z)
    assert not first and sp.expand(shifted.nth(0) - f.as_expr().subs({t: 0, x: y})) == 0
    bound = sum(max(map(abs, interval(sp.Poly(shifted.nth(k), y, z), [alpha, beta])))
                * T_MAX**(k-2) for k in range(2, shifted.degree()+1))
    places = 2 * len(str(limit)) + 8
    denominator = 10**places
    alpha0 = Fraction(math.floor(denominator * sum(alpha) / 2), denominator)
    beta0 = Fraction(math.floor(denominator * sum(beta) / 2), denominator)
    alpha_error = max(abs(alpha0 - a) for a in alpha)
    beta_error = max(abs(beta0 - b) for b in beta)
    assert alpha_error * limit**2 + beta_error * limit < 1
    return alpha0, beta0, math.ceil(bound / 12_000) + 1


if __name__ == "__main__":
    limit, degree, a, p, bound, resultant = runge_bound()
    limit = 10**len(str(limit))
    alpha, beta, error = shell_parameters(limit)
    print(START, limit, error)
    print(alpha.numerator, alpha.denominator)
    print(beta.numerator, beta.denominator)
    print("degree", degree + 4)
    print("multiplier", *(int(c) for c in a))
    print("resultant", sp.factor(resultant.as_expr()))
