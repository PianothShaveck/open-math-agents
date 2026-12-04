"""Exact interval tests for the limiting exponents on the two forced orbits."""
from fractions import Fraction


def f(n):
    return (n*n+n+4)//2


def test(x, y, p, q, upper):
    for k in range(10):
        if upper:
            a = Fraction(y+2, 2)**q
            b = Fraction(x, 2)**p
        else:
            a = Fraction(x+2, 2)**p
            b = Fraction(y, 2)**q
        if a < b and min(x,y) >= 2:
            return k
        x, y = f(x), f(y)
    raise AssertionError((p,q,upper))


if __name__ == "__main__":
    for x,y,p,q,upper in (
        (2,9,35,12,True),(1,5,47,16,False),
        (1,5,59,20,True),(2,10,3,1,False),
        (2,11,13,4,True),(1,6,10,3,False),
        (1,6,67,20,True),(2,12,27,8,False)
    ):
        k = test(x,y,p,q,upper)
        print(f"x={x}, y={y}, slope {'<' if upper else '>'} {p}/{q}: checked using iteration {k}")