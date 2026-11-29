#!/usr/bin/env python3
"""Print exact parameters and decimal coefficients for the Lean bounds."""

from decimal import Decimal, getcontext
from fractions import Fraction

getcontext().prec = 60


def as_decimal(x):
    return Decimal(x.numerator) / x.denominator


def log_inverse(x):
    return -as_decimal(x).ln()


densities = (Fraction(2, 3), Fraction(1711, 6144), Fraction(1, 16))
a, b, c = (log_inverse(x) for x in densities)
radix_loss = 2**14 * 33**4 * 17**2
prefactor = Fraction(1617 * 400000017 * 145 * radix_loss, 1)
for rho in densities:
    prefactor /= rho
print("Three-stage bound for every k >= 9 and N >= 1")
for index, rho in enumerate(densities, 1):
    print(f"rho{index} = {rho} = {as_decimal(rho):.42f}")
print(f"A = log(3/2) = {a:.42f}")
print(f"B = log(6144/1711) = {b:.42f}")
print(f"C = log(16) = {c:.42f}")
print("z = (8*A*B*C*log(2*N))^(1/4)")
print(f"leading exponent 4*(8*A*B*C)^(1/4) = {4*(8*a*b*c).sqrt().sqrt():.42f}")
print(f"radixLoss = 2^14 * 33^4 * 17^2 = {radix_loss}")
print("dimension factors are (1+z/A)*(1+z/B)*(1+z/C)")
print(f"denominator constant including density prefactors = {prefactor} = {as_decimal(prefactor):.42f}")
print("affine block in period-one coordinates: [0,1/3) union [7/12,11/12)")
print("quartic terminal interval: [0,1/16)")
print(f"separately certified cubic density = 25/144 = {as_decimal(Fraction(25, 144)):.42f}")
print("cubic residue caps (2/9,1/8) at Q=2; baseline density=7/48")
print("Behrend bounds for k=3 and k=4, every N >= 1")
print("zB = sqrt(2*log(2)*log(3*N)); bound = N*exp(-2*zB)/(152*(1+zB/log(2)))")
print(f"Behrend leading exponent 2*sqrt(2*log(2)) = {2*(2*Decimal(2).ln()).sqrt():.42f}")
print("Classical Mathlib bound = N*exp(-4*sqrt(log(N))) for every N")
