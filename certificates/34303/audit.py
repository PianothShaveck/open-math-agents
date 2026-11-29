"""Exact independent enumeration of the 34303 branch of #101380."""
from fractions import Fraction
from functools import cache
from math import isqrt, prod

BASE = (3, 5, 7, 13, 67, 2311, 8191, 16381, 34303)
CORE = Fraction(2**30 + 1, 2**30) * Fraction(17**32 + 1, 17**32)

@cache
def prime(p):
    return p >= 2 and all(p % d for d in range(2, isqrt(p) + 1))

def candidates(open_factors, window):
    divisors = [1]
    for p in open_factors:
        divisors += [p * d for d in divisors if p * d <= window]
    result = set()
    for odd in divisors:
        while odd <= window:
            p = (1 << (window // odd).bit_length()) * odd - 1
            if p + 1 < 2 * window and prime(p):
                result.add(p)
            odd *= 17
    return sorted(result)

def verify():
    max_upper = Fraction(0)
    states = leaves = max_window = max_depth = 0

    def visit(known, excluded, n, weight, depth):
        nonlocal states, leaves, max_upper, max_window, max_depth
        states += 1
        max_window, max_depth = max(max_window, n), max(max_depth, depth)
        open_factors = [p for p in known if p not in (5, 13)
                        and all((q + 1) % p for q in known)]
        power, j = 17, 1
        while power <= n:
            power *= 17
            j += 1
        upper = (CORE * weight * Fraction(n + 1, n - 1)**len(open_factors)
                 * Fraction(n + 1, n - 3)**j * Fraction(power, power - 3))
        if upper < 2:
            leaves += 1
            max_upper = max(max_upper, upper)
            return
        q = next((p for p in candidates(open_factors, n)
                  if p not in known and p not in excluded), None)
        if q is None:
            visit(known, excluded, 2*n-1, weight, depth+1)
        else:
            visit((q,)+known, excluded, q, weight * Fraction(q+1, q), depth+1)
            visit(known, excluded | {q}, n, weight, depth+1)

    visit(BASE, {4621}, 3899, prod(Fraction(q+1,q) for q in BASE), 0)
    assert max_upper < Fraction(199999999905, 100000000000)
    print(f'{states} states, {leaves} terminal bounds, depth {max_depth}, max window start {max_window}')
    print(f'Largest exact upper bound = {max_upper}')
    print(f'All terminal bounds < 1.99999999905')

if __name__ == '__main__':
    verify()
