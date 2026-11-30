"""Exact rational endpoint checks for the two-row modulo-7 bound in Results.md."""
from fractions import Fraction as F
from math import isqrt


def polynomial(x):
    return x**3 + x**2 - 2*x - 1


# The roots are 2 cos(2 pi j / 7) for 1 <= j <= 3.
intervals = ((124697, 124699), (-44505, -44503), (-180195, -180193))
for lo, hi in intervals:
    assert polynomial(F(lo, 100000)) * polynomial(F(hi, 100000)) < 0
w = F(3494, 1000)
beta = F(445, 1000)
assert sum(max(abs(lo), abs(hi)) for lo, hi in intervals) < w * 100000
assert min(min(abs(lo), abs(hi)) for lo, hi in intervals) > beta * 100000


def t_interval(h):
    # t = sqrt((2/5)/(1-h^2)). Round both ways using integers only.
    x = F(2, 5) / (1 - h*h)
    den = 10**10
    floor = isqrt(x.numerator * den**2 // x.denominator)
    return F(floor, den), F(floor + 1, den)


def min_v(h):
    return max(0, h - (w*h - 1)/beta) / w


def cell(lo, hi):
    return 2*t_interval(lo)[0] + F(1, 5) / (t_interval(hi)[1]*(1-min_v(hi)))


def main():
    # h >= 1/W > 0.286. Above 0.328, 2t+1/(5t) is increasing.
    assert 1/w > F(286, 1000)
    bounds = [cell(F(i, 10000), F(i+1, 10000)) for i in range(2860, 3280)]
    lo, hi = t_interval(F(328, 1000))
    bounds.append(2*lo + 1/(5*hi))
    floor = min(bounds)
    assert floor > F(1637, 1000)
    print(f"{len(bounds)-1} rational cells and one increasing tail; "
          f"lower bound {floor}, approximately {float(floor):.9f}")


if __name__ == "__main__":
    main()
