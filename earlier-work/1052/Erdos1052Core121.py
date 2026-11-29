from math import gcd, prod
from functools import cache
from subprocess import check_output
from collections import Counter

@cache
def factorint(n):
    out = check_output(["factor", str(n)], text=True)
    return Counter(map(int, out.split(":")[1].split()))

@cache
def certified_prime(p):
    if p == 2:
        return True
    if p < 3 or p % 2 == 0:
        return False
    factors = factorint(p - 1)
    assert prod(r**v for r, v in factors.items()) == p - 1
    assert all(certified_prime(r) for r in factors)
    # Lucas criterion with a completely certified factorization of p-1.
    return any(pow(g, p-1, p) == 1 and
               all(gcd(pow(g, (p-1)//r, p)-1, p) == 1 for r in factors)
               for g in range(2, p))

def support(a):
    pending = [2**a+1, 122]
    forced = set()
    while pending:
        n = pending.pop()
        factors = factorint(n)
        assert prod(int(r)**v for r,v in factors.items()) == n
        assert all(certified_prime(r) for r in factors)
        for r in factors:
            if r not in (2,11) and r not in forced:
                forced.add(r)
                pending.append(r+1)
    return sorted(forced)

for a in range(5,64):
    s = support(a)
    lhs = (2**a+1)*122*prod(p+1 for p in s)
    rhs = 2**(a+1)*121*prod(s)
    assert lhs != rhs
    print(a, lhs-rhs, *s)
