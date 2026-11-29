"""Print the exact density ratios and high-precision two-stage coefficients."""

from decimal import Decimal, localcontext
from fractions import Fraction

with localcontext() as ctx:
    ctx.prec = 60
    for k, density1, density2 in [
        ("5", Fraction(3, 5), Fraction(1, 4)),
        ("6", Fraction(3, 5), Fraction(1, 4)),
        ("7", Fraction(9, 14), Fraction(49, 192)),
        ("8 baseline", Fraction(9, 14), Fraction(641, 2304)),
        ("8 refined", Fraction(9, 14), Fraction(1711, 6144)),
    ]:
        a = (Decimal(density1.denominator) / density1.numerator).ln()
        b = (Decimal(density2.denominator) / density2.numerator).ln()
        coefficient = 3 * ((4 * a * b).ln() / 3).exp()
        print(f"k={k}, rho1={density1}, rho2={density2}, C={coefficient:.40f}")
