"""Compute an explicit cutoff and density from rotation_cover.cpp output."""
from fractions import Fraction
from math import gcd, prod
from pathlib import Path

missed = Fraction(1)
moduli = []
cutoff = 0
for row in Path(__file__).with_name("rotation-cover.log").read_text().splitlines():
    p, mesh, count, minimum, margin = map(int, row.split())
    assert margin == minimum - 3*p > 0
    modulus = p*p
    assert gcd(modulus, prod(moduli)) == 1
    moduli.append(modulus)
    roots = {}
    for d in range(modulus):
        roots.setdefault(pow(d, 4, modulus), d)
    # M=2n-d^4; sufficient is margin^2*M >= 3*(p*mesh)^2*d^4.
    # Add 1 to ensure M>0, even for d=0.
    numerator = (margin**2 + 3*(p*mesh)**2)*max(roots.values())**4
    cutoff = max(cutoff, 1 + numerator//(2*margin**2))
    missed *= Fraction(modulus-len(roots), modulus)
print("Cutoff", cutoff)
print("Fraction of all integers missed (evens covered):", missed/2)
print("Upper bound on missed share in complete periods:", float(missed/2))
