"""Exact certificate for the first-layer cutoff X=2**20."""
from math import isqrt, prod

X = 2**20
prime = bytearray([1]) * (X + 2)
prime[:2] = bytes(2)
def strike(table, start, step):
    table[start::step] = bytes(len(range(start, len(table), step)))
for k in range(2, isqrt(X + 1) + 1):
    if prime[k]:
        strike(prime, k*k, k)
eligible = prime.copy()
for ell in range(5, X + 2, 6):
    if prime[ell]:
        strike(eligible, ell - 1, ell)
good = [p for p in range(7, X + 1, 6) if eligible[p]]
bits = (3**12 * prod(good) * X**22).bit_length()
print(len(good), bits)
# For a >= 2**15, every root q >= 2*a+1 > 2**16.
# Hence 16*r < a, and a < 2*r + bits gives 7*a < 8*bits.
print(max(2**15-1,(8*bits-1)//7))
