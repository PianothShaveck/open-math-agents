"""Replay the disjoint cover for 274423 | n, H3 of PR 101279.

From this directory in WSL:
    flock /tmp/erdos142-lean.lock python3 Erdos1052H2Cover274423.py

A crossing family consists of individually eligible candidates with disjoint
ordinary supplies whose joint weight crosses 2. The path cover majorizes its
weight at every horizon, including candidates beyond the cutoff (dyadic tail).
The family witnesses a limitation of that upper bound. Branching on a family
member changes the deficiency threshold and can still exclude a completion.
"""
from collections import Counter
from fractions import Fraction as F
from functools import cache
from math import prod
from pathlib import Path
from unittest.mock import patch
import json
import runpy

import Erdos1052H3Branch18223 as branch
import Erdos1052H3Branch18223Cover as cover_module
from Erdos1052H3Branch18223Conditional import conditional

HERE = Path(__file__).resolve().parent
audit = runpy.run_path(str(HERE / 'Erdos1052H2-frontiers.py'))
rows = json.loads((HERE / 'Erdos1052H2-frontiers.json').read_text())['274423']
saved = tuple(p for p, trace in rows)
BASE = saved[:9]
possible_prime = branch.possible_prime


def eligible(q):
    return (q >= 314227 or (q+1) % 4621 != 0) and possible_prime(q)


def weight(X):
    return prod(F(p+1, p) for p in X)


def coverage(X, O, N, U, h):
    W = weight(X)
    threshold = W / (2-W)
    K = sum(branch.valuation(p+1, 2) for p in X)
    J = sum(branch.valuation(p+1, 17) for p in X)
    m = max(1698, K, threshold.numerator.bit_length()-threshold.denominator.bit_length())
    while 2**m <= threshold:
        m += 1
    m += (6-m) % 12
    while not audit['legal_u'](m//6):
        m += 12
    e = 512 * max(1, (J+511)//512)
    while 17**e <= threshold:
        e += 512
    with patch.object(cover_module, 'possible_prime', lambda q: q > threshold and eligible(q)):
        upper, _, edges = cover_module.cover(X, O, N, U, h)
    upper *= ((1+F(1, 2**m)) * (1+F(1, 17**e)) /
              ((1+F(1, 2**1698)) * (1+F(1, 17**512))))
    return upper, edges


@cache
def certify(q, factors):
    for trace in range(1, 256):
        try:
            audit['verify_prime'](q, factors, trace)
        except AssertionError:
            continue
        return
    raise ValueError(f'No Lucas certificate for {q}')


def spend(q, available):
    d = q+1
    factors = set()
    for p in (2, 17):
        if d % p == 0:
            factors.add(p)
        while d % p == 0:
            d //= p
    used = {p for p in available if d % p == 0}
    if prod(used) != d:
        return False
    certify(q, tuple(sorted(factors | used)))
    available.difference_update(used)
    available.add(q)
    return True


def crossing(row, edges):
    X, N, U = row
    available = set(audit['opens'](X))
    W = weight(X)
    total = W
    chosen = []
    for q in sorted(edges):
        assert q >= N and q not in U and q not in X and W*F(q+1, q) < 2
        if spend(q, available):
            chosen.append(q)
            total *= F(q+1, q)
            if total > 2:
                return chosen
    return None


def advance(states, cap):
    survivors = []
    counts = Counter()

    def frontier(X, O, N, U, S, D, m, e):
        for h in (6, 12):
            if coverage(X, O, N, U, h)[0] < 2:
                counts[h] += 1
                return
        survivors.append((X, N, frozenset(p for p in U if p >= N)))

    with patch.object(branch, 'possible_prime', eligible):
        for X, N, U in states:
            counts.update(branch.search(X, N, cap, on_frontier=frontier, excluded=U))
    print(cap, dict(counts), len(survivors), flush=True)
    return survivors


def test_remaining(states):
    stats = Counter()
    for row in states:
        X, N, U = row
        O = sorted(audit['opens'](X))
        # Verify the primes used by the family in increasing order.
        available = set()
        for p in sorted(X):
            assert spend(p, available)
        assert available == set(O) | {5, 13}
        for h in (8, 16):
            upper, edges = coverage(X, O, N, U, h)
            if upper < 2:
                stats['under'] += 1
                break
            family = crossing(row, edges)
            if family:
                stats['crossing'] += 1
                break
        else:
            raise ValueError('Unresolved path cover')
        if upper < 2:
            continue
        threshold = weight(X)/(2-weight(X))
        with patch.object(cover_module, 'possible_prime', lambda q: q > threshold and eligible(q)):
            for h in (14, 20):
                status, _, chosen = conditional(dict(X=X, N=N, U=U), h, 50000)
                if status == 'closed':
                    break
                assert status == 'survives'
                available = set(O)
                assert all(spend(q, available) for q in chosen)
                M = 1 + (N-1)*2**h
                j = 1
                while 17**j <= M:
                    j += 1
                finite = weight(X)*weight(chosen)
                tail = F(M+1, M-1)**len(available)*F(M+1, M-3)**j*F(17**j, 17**j-3)
                # The conditional witness survives even in the limit of both exponents.
                assert finite < 2 <= finite*tail
        stats[status] += 1
    print('Final tests', dict(stats), flush=True)
    assert stats == dict(under=26, crossing=2139, closed=3, survives=2136)


def long_frontier():
    print('Saved path', audit['verify_path'](274423, rows), flush=True)
    available = audit['opens'](saved)
    W = weight(saved)
    threshold = W/(2-W)
    family = []
    for index, a, b in ((209, 299, 28), (212, 72, 79)):
        p = saved[index-1]
        q = 2**a * 17**b * p - 1
        assert p in available and q > max(saved) and threshold < q < 2*threshold
        audit['verify_prime'](q, {2, 17, p}, 3)
        assert spend(q, available)
        family.append(q)
    assert W*weight(family) > 2


if __name__ == '__main__':
    long_frontier()
    assert audit['opens'](BASE) == {4621, 274423}
    for k in (9, 10, 19, 20):
        X = saved[:k]
        N = 24937 if k == 9 else max(X)
        upper, _ = coverage(X, sorted(audit['opens'](X)), N, (), 14)
        assert upper > 2
        print('Prefix length', k, 'scaled excess', float(N*(upper/2-1)), flush=True)
    states = [(BASE, 24937, frozenset())]
    for cap, expected in ((10**7, 3), (10**9, 73), (10**11, 2165)):
        states = advance(states, cap)
        assert len(states) == expected
        if cap == 10**7:
            for row in states:
                X, N, U = row
                _, edges = coverage(X, sorted(audit['opens'](X)), N, U, 8)
                family = crossing(row, edges)
                assert family is not None
                print('First cut', X[-4:], family, flush=True)
    test_remaining(states)
