"""Exact root, shift and residual-cofactor tests for the H2 of reduction 63098."""
from collections import Counter
from fractions import Fraction
from math import isqrt, prod

LIMIT = 2_000_000
ANCHORS = (5, 11, 23, 47, 53)
FORBIDDEN = {7, 17, 67, 83, 331, 661}
prime = bytearray([1]) * (LIMIT + 2)
prime[:2] = bytes(2)
for d in range(2, isqrt(LIMIT + 1) + 1):
    if prime[d]:
        prime[d*d::d] = bytes(len(prime[d*d::d]))
small = [d for d in range(2, isqrt(LIMIT + 1) + 1) if prime[d]]


def factors(n):
    for d in small:
        if d*d > n:
            break
        while n % d == 0:
            yield d
            n //= d
    if n > 1:
        yield n


def audit(p, roots, anchor):
    forced = set(roots) | {anchor}
    pending = list(forced)
    usage = Counter(roots)
    while pending:
        r = pending.pop()
        if r in FORBIDDEN:
            return False, False
        for d in factors(r+1):
            usage[d] += 1
            if d > 3:
                if usage[d] > 1:
                    return False, False
                if d not in forced:
                    forced.add(d)
                    pending.append(d)

    cofactor = ((1 << p) + 1) // (3 * prod(roots))
    # All missing roots exceed LIMIT. Known forced nonroots are smaller.
    # If cofactor = 2 mod 3 an extra bad root is necessary. If cofactor
    # = 3 mod 8 with no missing bad roots, a missing root q = 19 mod 24
    # needs a child 2 mod 3. That child may already be the unused anchor.
    spare = any(r % 3 == 2 and usage[r] == 0 for r in forced)
    extra = int(cofactor % 3 == 2 or (cofactor % 8 == 3 and not spare))
    mass = Fraction(prod(r+1 for r in forced), prod(forced))
    old = new = False
    for k in range(2, 5):
        limit = Fraction(9, 8)**k
        if usage[3] <= 2*k-1 and mass < limit:
            old = True
            if (usage[3]+extra <= 2*k-1 and
                    mass * ((1 << p)+1) <= limit * (1 << p)):
                new = True
    return old, new


if __name__ == "__main__":
    totals = Counter()
    gained = []
    for p in range(401, 20000, 3):
        if not prime[p]:
            continue
        roots = [q for q in range(2*p+1, LIMIT+1, 2*p)
                 if prime[q] and pow(2, p, q) == q-1]
        baseline, residual = map(any, zip(*(audit(p, roots, s) for s in ANCHORS)))
        totals["tested"] += 1
        totals["with roots"] += bool(roots)
        totals["original exclusions"] += not baseline
        totals["residual exclusions"] += not residual
        if baseline and not residual:
            gained.append(p)
    print(dict(totals))
    print("Additional exponents:", gained)

