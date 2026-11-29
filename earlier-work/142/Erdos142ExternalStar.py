"""Exact checks for the external-star argument; no claim about hard-regime targets."""
from fractions import Fraction
from itertools import combinations

def triples(a):
    a = set(a)
    return [(x,y,2*y-x) for x in sorted(a) for y in sorted(a)
            if x < y and 2*y-x in a]

for m in range(3,9):
    a = sorted({0} | {s*5**i for i in range(m) for s in (-1,1)})
    es = triples(a)
    assert es == sorted([(-5**i,0,5**i) for i in range(m)])
    assert not any(x+3*(y-x) in a for x,y,z in es)
    s = set(a)-{0}
    best = Fraction(1,(2*m)**2)
    # Enumerate every actual subset (not just the proposed extremal shapes).
    masks = [sum(1 << a.index(x) for x in e) for e in es]
    for mask in range(1,1 << len(a)):
        r = mask.bit_count()
        t = sum(mask & e == e for e in masks)
        assert Fraction(r+t,r**3) >= best
    print(f'm={m}: all {2**len(a)-1} subsets checked; external degree={m}')

# Complete cardinality possibilities of the star, up to m=300.
for m in range(3,301):
    for r in range(2*m+1):
        k = max(0,r-m)
        assert (r+1)**3 <= 4*m*m*(r+1+k)
print('Cardinality certificate checked for 3 <= m <= 300.')

# Exact expectation formula for S united with a Bernoulli subset of B.
for s in range(1,6):
    for b in range(1,8):
        for q in (Fraction(1,4), Fraction(1,2), Fraction(3,4), Fraction(1)):
            from math import comb
            lhs = sum(comb(b,j)*q**j*(1-q)**(b-j)*(s+j)**3 for j in range(b+1))
            rhs = s**3+q*b*(3*s*s+3*s+1)+3*q*q*b*(b-1)*(s+1)+q**3*b*(b-1)*(b-2)
            assert lhs == rhs
print('Exact cubic expectation formula checked.')
