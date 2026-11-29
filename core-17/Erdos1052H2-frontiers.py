"""Verify the saved H2 search paths, exponent cuts and two partial-balance examples."""
import json
from fractions import Fraction
from itertools import combinations, count
from math import gcd, isqrt, prod
from pathlib import Path


def trace_mod(trace, index, modulus):
    """Compute the trace of the index-th power of a determinant-one matrix."""
    a, b = 2, trace
    for bit in bin(index)[2:]:
        mid = (a * b - trace) % modulus
        if bit == '0':
            a, b = (a*a - 2) % modulus, mid
        else:
            a, b = mid, (b*b - 2) % modulus
    return a


def verify_prime(p, factors, trace):
    """All prime divisors of p+1 must already have been verified."""
    remainder = p + 1
    for q in factors:
        assert remainder % q == 0
        while remainder % q == 0:
            remainder //= q
    assert remainder == 1
    assert gcd(trace*trace - 4, p) == 1 and trace_mod(trace, p+1, p) == 2 % p
    for q in factors:
        assert gcd(trace_mod(trace, (p+1)//q, p) - 2, p) == 1
    # For any prime r|p the distinct reciprocal characteristic roots have order
    # exactly p+1. They lie in F_r or are exchanged by Frobenius in F_{r^2}.
    # Consequently p+1 divides r-1 or r+1, which forces r=p.


def small_prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p)+1))


def valuation(n, p):
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def legal_u(u):
    if u <= 1:
        return False
    d = 2
    while d*d <= u:
        if u % d == 0:
            if d < 283 or d % 8 not in (1, 3):
                return False
            while u % d == 0:
                u //= d
        d += 1
    return u == 1 or (u >= 283 and u % 8 in (1, 3))


def opens(X):
    return {p for p in X if p not in (5, 13) and all((q+1) % p for q in X)}


def weight(X):
    return prod(Fraction(p+1, p) for p in X)


def dynamic_cut(X):
    K = sum(valuation(p+1, 2) for p in X)
    J = sum(valuation(p+1, 17) for p in X)
    m = 6 * next(u for u in count(max(2, (K+5)//6)) if legal_u(u))
    E = 512 * ((J+511)//512)
    W = weight(X)
    corrected = W * (1 + Fraction(1, 2**m))
    assert corrected < 2
    last_e = next(i for i in count() if corrected * (1 + Fraction(1, 17**i)) < 2) - 1
    O = opens(X)
    assert all(p % 1024 != 1 for p in O)
    assert 65 * prod(p for p in O if p % 4 == 1) < 2**m+1

    N = max(X)
    for advances in count():
        j = next(j for j in count(1) if 17**j > N)
        upper = (corrected * (1 + Fraction(1, 17**E))
                 * Fraction(N+1, N-1)**len(O) * Fraction(N+1, N-3)**j
                 * Fraction(17**j, 17**j-3))
        if upper < 2:
            return K, J, m, E, last_e, advances
        N = 2*N - 1


def verify_path(branch, rows):
    X = [p for p, _ in rows]
    seed = [3, 5, 7, 13, 67, 2311, 4621, 34303, branch]
    assert X[:9] == seed and X == sorted(set(X))
    used = {5, 13}
    known = set()
    W = Fraction(1)
    for i, (p, trace) in enumerate(rows):
        assert p not in (17, 127) and (p in seed or p >= 24937)
        if i >= len(seed):
            # Every stock window N before this inclusion has N <= p. One
            # fresh-root factor already keeps its rational upper bound above 2.
            assert W * Fraction(p+1, p-3) > 2
        factors = {q for q in known | {2, 17} if (p+1) % q == 0}
        verify_prime(p, factors, trace)
        ordinary = factors - {2, 17}
        assert ordinary.isdisjoint(used)
        assert all((p+1) % (q*q) for q in ordinary)
        if 4621 in ordinary:
            assert p >= 314227
        used.update(ordinary)
        known.add(p)
        W *= Fraction(p+1, p)
        if i == 8:
            assert known-used == ({4621,34303,131071} if branch == 131071 else {4621,274423})
    assert {67, 2311, 4621} <= used
    assert W < 2 < W * (1 + Fraction(1, 17**256))
    return dynamic_cut(X)


def verify_concrete(branch):
    X = [3,5,7,13,67,2311,4621,34303,branch]
    S = prod(p+1 for p in X)
    m, e = 1698, 512
    O = opens(X)
    D = 2**(m-valuation(S,2)) * 17**(e-valuation(S,17)) * prod(O)
    k, other = (13673, {11,113}) if branch == 131071 else (9827, {31,317})
    assert all(small_prime(q) for q in other)
    w = k*D-1
    verify_prime(w, O | other | {2,17}, 3)
    n = 2**m * 17**e * prod(X) * w
    M = (2**m+1) * (17**e+1) * S * (w+1)
    assert n < M < 2*n and gcd(M,(2*n)**2) == 2*n//w
    assert w % 13 != 12 and w >= 314227 and w % 4621 == 4620
    assert w > max(2**m+1, 17**e+1, max(X)+1)
    shifts = [2**m+1, 17**e+1, w+1] + [p+1 for p in X]
    for a, b in combinations(shifts, 2):
        common = gcd(a, b)
        for s in (2, 17):
            common //= s**valuation(common, s)
        assert common == 1


def verify_forced_factors():
    for base, e, p in [(17,256,150292432920577), (17,7680,15361),
                       (17,7680,138241), (17,8192,65537), (2,30354,202361),
                       (2,30486,2536435201), (2,1698,526381)]:
        assert small_prime(p) and pow(base,e,p) == p-1
    assert (150292432920577+1) % 13 == 0 and (138241+1) % 169 == 0
    assert 15361 < 24937 and (65537+1) % 9 == 0
    assert (202361+1) % 3 == 0 and (2536435201+1) % 7 == 0
    assert pow(2, (17**512+1)//2-1, (17**512+1)//2) != 1


if __name__ == '__main__':
    data = json.loads(Path(__file__).with_name('Erdos1052H2-frontiers.json').read_text())
    verify_forced_factors()
    short = {
        131071: [314227,10055263,42762751,67108351],
        274423: [314227,524287,1114111,2195383,2228221,2672671,42762751,
                 85525471,606076111,606076927,1368408031],
    }
    for branch in (131071, 274423):
        rows = data[str(branch)]
        result = verify_path(branch, rows)
        verify_concrete(branch)
        prefix = [p for p,_ in rows[:9]] + short[branch]
        assert all(small_prime(p) for p in short[branch])
        assert pow(2,1698,526381)==526380 and 526381 not in prefix
        print(branch, len(rows), 'primes. Long/short (K,J,m_min,E_min,last_e,advances)')
        print(result, dynamic_cut(prefix))

