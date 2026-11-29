"""Integer certificate for two required square components in the v41 != 2 branch."""
from fractions import Fraction
from math import isqrt, prod

LIMIT = 50_000
SCALE = 10**12
fixed = {3: 5, 5: 1, 7: 1, 11: 1, 13: 1, 17: 1, 19: 1, 23: 1,
         29: 2, 31: 1, 37: 1, 59: 2, 61: 2}
capacity = fixed.copy()
for q, e in fixed.items():
    shifted = q**e + 1
    for p in capacity:
        while shifted % p == 0:
            shifted //= p
            capacity[p] -= 1
assert min(capacity.values()) == 0
fixed_product = prod(1 + Fraction(1, q**e) for q, e in fixed.items())
lower = 1 - (1 + Fraction(1, 2**24)) * fixed_product / 2
prime = bytearray([1]) * (LIMIT + 1)
prime[:2] = bytes(2)
for p in range(2, isqrt(LIMIT) + 1):
    if prime[p]:
        prime[p*p::p] = bytes((LIMIT - p*p)//p + 1)

def contribution(q, e):
    return (SCALE + q**e - 1) // q**e

def allowed(q, e):
    return all(pow(q, e, p**(k+1)) != p**(k+1)-1 for p, k in capacity.items())

def bound(omitted):
    total = 0
    premiums = {p: [] for p in capacity}
    for q in range(41, LIMIT):
        if q in fixed or not prime[q]:
            continue
        # Only exclusions below 8 are needed. The fallback covers every e >= 8.
        nonsquare = next((e for e in range(3, 8) if allowed(q, e)), 8)
        base = contribution(q, nonsquare)
        total += base
        if q == 41 or q in omitted or not allowed(q, 2):
            continue
        gain = contribution(q, 2) - base
        owner = next((p for p in capacity if (q*q+1) % p == 0), None)
        if owner is None:
            total += gain
        else:
            premiums[owner].append(gain)
    for p, values in premiums.items():
        total += sum(sorted(values, reverse=True)[:capacity[p]])
    upper = Fraction(total, SCALE) + Fraction(1, 2*(LIMIT-1))
    return total, upper

if __name__ == '__main__':
    print("lower", lower, float(lower))
    for omitted in [(71, 79), (71, 89), (79, 89)]:
        units, upper = bound(omitted)
        assert upper < lower
        print(omitted, units, upper, float(upper))
    assert [q*q+1 for q in (71,79,89)] == [2*2521,2*3121,2*17*233]
    assert all(prime[p] for p in (2521,3121,233))
