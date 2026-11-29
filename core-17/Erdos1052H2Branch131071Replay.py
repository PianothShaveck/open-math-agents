"""Replay the disjoint-block and simultaneous source interval test on H2 of #101279.

Run with Python and PARI/GP under the shared WSL replay lock. Only the 131071
rows are read. The prefix and singleton suppliers use the H2 Lucas criteria.
PARI separately certifies two entire subtrees of the same actual 17-seed.

Fix their common exponent e0. Every odd divisor t prime in that seed has
v2(ord_t(17)) = 1101, so t > 2**1101, beyond the stored prefix. Take an
arbitrarily large prime r = 1 mod 24 above 17**e0+1 and put m=6*r. Outside
5,13 every prime divisor of the binary seed has order 4*r or 12*r for 2,
so it exceeds every prime in the 17-seed and every descending child thereof.
The valuations at 5 and 13 are one by lifting. The explicitly realized two
17-subtrees avoid both fixed binary components.

Writing x=2**r, h=2**((r+1)//2), we have h*h=2*x. Each U(sign)=x+1+sign*h
divides V(-sign)=x**3+1-sign*x*h because x*x=-1 and sign*h=-x-1 modulo U.
The two U factors are coprime and so are the two V factors. The product of
both U factors, x*x+1, is coprime to x**4-x*x+1 (their gcd divides 3).
The congruences x=h=2 mod 65 place 5 in U(+) and 13 in V(+)/U(-).
This gives the four independent source groups used in split_binary.

The five intervals permit continuous tail weights. Realizing the remaining
source descendants as disjoint prime trees is an additional condition.
In particular neither certified 17-root divides the mandatory primitive
component (17**(2**1100)+1)/2.
"""
import json
import subprocess
from decimal import Decimal, localcontext
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import lcm, prod
from pathlib import Path
from runpy import run_path


HERE = Path(__file__).resolve().parent
audit = run_path(str(HERE / "Erdos1052H2-frontiers.py"))
ENDPOINTS = [
    [2281, [[1100,101],[1118,3],[1123,140],[1104,185],[1128,301]]],
    [3217, [[1100,293],[1129,170],[1132,257],[1132,295],[1122,347]]],
]


def supplied_trees():
    code = (HERE/"Erdos1052H2Branch131071Endpoints.gp").read_text()
    verification = subprocess.run(["gp","-fq"],input=code+"\ncheck_pair("+json.dumps(ENDPOINTS)+")\n",
                                  capture_output=True,text=True,check=True)
    assert "Both have valuation one in the same 17-seed; e0 bits 24134" in verification.stdout
    print(verification.stdout.strip(), flush=True)
    nodes, roots = set(), []
    for h, pairs in ENDPOINTS:
        leaves = [2**h-1] + [(17**j << k)-1 for k,j in pairs]
        t = 2*prod(leaves)-1
        assert nodes.isdisjoint(leaves+[t])
        nodes.update(leaves+[t])
        roots.append(t)
    return nodes, lcm(*(t-1 for t in roots))//2


def source_witness(lo, hi):
    """Find a,b by continued fractions, then certify using integers only."""
    width = hi-lo
    target_q = 16*width.denominator//width.numerator + 1
    with localcontext() as ctx:
        ctx.prec = 2*len(str(target_q)) + 48
        log_two = Decimal(2).ln()
        theta = Decimal(17).ln()/log_two - 4
        mid = (lo+hi)/2
        target = (Decimal(mid.numerator)/Decimal(mid.denominator)).ln()/log_two
        num0, num1, den0, den1 = 0, 1, 1, 0
        while den1 < target_q:
            k = int(theta)
            num0, num1 = num1, k*num1+num0
            den0, den1 = den1, k*den1+den0
            theta = 1/(theta-k)
        nearest = int(target*den1 + Decimal("0.5"))
        b = nearest*pow(num1, -1, den1) % den1

    # Enclose 17**b/2**a throughout binary powering. The large integer
    # exponent is never expanded into a power of 17.
    precision = target_q.bit_length() + b.bit_length() + 32
    scale = 1 << precision
    low = high = scale
    a = 0
    for bit in bin(b)[2:]:
        factor = 17 if bit == "1" else 1
        low_sq = low*low*factor
        high_sq = high*high*factor
        shift = low_sq.bit_length()-1-2*precision
        div = 1 << (precision+shift)
        low = low_sq//div
        high = -(-high_sq//div)
        a = 2*a+shift
    lower, upper = Fraction(low,scale), Fraction(high,scale)
    assert lo < lower <= upper < hi
    return a, b, lower, upper


def split_binary(components, support):
    """Four disjoint binary root products and the odd part of the 17-seed.

    For a prime r=1 mod 24 set x=2**r, h=2**((r+1)//2),
    U(+/-)=x+1 +/- h, V(+/-)=x**3+1 +/- x*h.  After the fixed roots
    5 and 13 the four products are U(+)/5, U(-), V(+)/(13*U(-)),
    V(-)/U(+).  Their leading terms are 2**(d*r)/c for
    (d,c) = (1,5),(1,1),(2,13),(2,1). Each quotient by its leading
    term tends to 1. The total of the four d is 6.
    """
    blocks = [(206,144,67,3), (217,19,86,3), (274,58,23,3),
              (256,197,6,4), (283,108,3,3)]
    parents = [support[i] for i, *_ in blocks]
    assert len(set(parents)) == len(parents)
    # For a primitive root t outside +/-1 mod 17, t+1=2D and D=1 mod
    # 512. Allow even arbitrarily many new children of type (-1,-1).
    # The three exceptional 512 residues still cannot enter D. The
    # exceptional residue 7 mod 17 must then occur,
    # accompanied by an odd number of the ordinary (-1,-1) residues.
    # Thus t=2 mod 17 and it uses the sole such child. The full primitive
    # product is 9 mod 17, outside +/-1,+/-2. A new child of exceptional
    # type is needed even after the two complete 17 branches are attached.
    signatures = Counter((p%512,p%17) for p in components if p not in (5,13))
    assert signatures == {(511,16):63,(127,16):1,(511,7):1,(445,16):1,(503,16):1}
    assert all(prod(ds)%512 not in (1,511) for n in (1,2,3)
               for ds in combinations((127,445,503),n))
    assert (2*(-7)-1)%17 == 2 and pow(2,-1,17) not in (1,16,2,15)
    assert all((p%512,p%17)==(511,16) for p in parents)
    groups = [set(components[p]) for p in parents]
    fixed = components[5] | components[13]
    assert fixed == {3,5,7,13}
    groups[0].update(set(support)-fixed-set.union(*groups))
    weights = [audit["weight"](group) for group in groups]
    fixed_weight = audit["weight"](fixed)
    assert prod(weights)*fixed_weight == audit["weight"](support)
    extra, e0 = supplied_trees()
    assert min(extra) > max(support)
    groups[-1].update(extra)
    weights[-1] *= audit["weight"](extra)
    caps = []
    for p, (_,k,j,h) in zip(parents,blocks):
        q = (p*17**j << k)-1
        assert q > support[-1]
        audit["verify_prime"](q, {2,17,p}, h)
        caps.append(Fraction(q+1,q))

    # In each of the four binary groups certify a power ratio strictly
    # inside the remaining interval, preserving room for all later groups.
    low_product = high_product = fixed_weight
    a_used, b_used = [], []
    # The exact binary root products normalized by their leading terms
    # differ from 1 by less than eps for any sufficiently large r.
    eps = Fraction(1,2**4096)
    for i, (c, shift) in enumerate([(5,3),(1,0),(13,4),(1,0)]):
        later = prod(weights[i+1:])
        lo = max(weights[i], 2/(low_product*later*prod(caps[i+1:])))
        hi = min(weights[i]*caps[i], 2/(high_product*later))
        normalizer = Fraction(1 << shift, c)
        assert 1 < lo*normalizer < hi*normalizer < 2
        a,b,low,high = source_witness(lo*normalizer,hi*normalizer)
        a_used.append(a+shift)
        b_used.append(b)
        assert weights[i]*(1+eps) < low/normalizer <= high/normalizer < weights[i]*caps[i]*(1-eps)
        low_product *= low/normalizer
        high_product *= high/normalizer
        assert b > sum(audit["valuation"](p+1,17) for p in groups[i])+blocks[i][2]
    assert weights[-1]*(1+eps) < 2/high_product <= 2/low_product < weights[-1]*caps[-1]
    # After taking r,e large, the four leading weights can be divided by
    # the exact source corrections without leaving their strict intervals.
    # K_i=d_i*r-a_i, J_i=b_i; K_T=sum(a_i)-7, J_T=e-sum(b_i).
    assert sum(a_used)-7 > sum(audit["valuation"](p+1,2) for p in groups[-1])+blocks[-1][1]
    assert e0-sum(b_used) > sum(audit["valuation"](p+1,17) for p in groups[-1])+blocks[-1][2]
    print("Four binary factors and the 17-seed: strict simultaneous intervals;"
          " bits in the four certified 17 allocations:", [b.bit_length() for b in b_used], flush=True)


def replay(rows, size, blocks):
    components = {}
    available = set()
    support = [p for p, _ in rows[:size]]
    k = j = 0
    for p, trace in rows[:size]:
        parents = {q for q in components if (p+1) % q == 0}
        assert parents <= available
        assert all((p+1) % (q*q) for q in parents)
        factors = parents | {q for q in (2, 17) if (p+1) % q == 0}
        audit["verify_prime"](p, factors, trace)
        assert 4621 not in parents or p >= 314227
        assert p in (3, 5, 7, 13, 67, 2311, 4621) or p >= 24937
        assert p != 127 and (p+1) % 13
        component = {p}
        for q in parents:
            component.update(components.pop(q))
        components[p] = component
        available.difference_update(parents)
        if p not in (5, 13):
            available.add(p)
        k += audit["valuation"](p+1, 2)
        j += audit["valuation"](p+1, 17)
        if p == 131071:
            assert available == {4621, 34303, 131071} and p+1 == 2**17
    assert support == sorted(set(support))
    assert set().union(*components.values()) == set(support)
    assert sum(map(len, components.values())) == size
    assert 4621 not in available
    weight = audit["weight"](support)
    gap = 2/weight - 1
    assert gap > 0
    factors = []
    for index, twos, seventeens in blocks:
        parent = support[index]
        assert parent in available
        q = (parent * 17**seventeens << twos) - 1
        assert q > support[-1] and (q+1) % 13
        if size == 306:
            assert q >= 1+(24936 << 1000)
        audit["verify_prime"](q, {2, 17, parent}, 3)
        factors.append(Fraction(q+1, q))
    assert blocks[0][0] != blocks[1][0]
    assert all(weight*f < 2 for f in factors)
    assert weight*prod(factors) > 2

    # Colour the second parent's entire component T and every other component
    # S. The binary seed's fixed roots 5 and 13 are in S. Both singleton
    # blocks are usable even when all merges must preserve the colour.
    tree_t = components[support[blocks[1][0]]]
    assert tree_t.isdisjoint({5, 13, support[blocks[0][0]]})
    wt = audit["weight"](tree_t)
    ws = weight/wt
    lo = max(ws, 2/(wt*factors[1]))
    hi = min(ws*factors[0], 2/wt)
    assert 1 < lo < hi < 2
    a, b, _, _ = source_witness(lo, hi)
    assert a > k+2 and b > j+sum(x[2] for x in blocks)
    ratios = [int(10000*(f-1)/gap) for f in factors]
    print(f"{size} primes; K={k}, J={j}; first-supplier contributions in "
          f"ten-thousandths of the relative gap (floored): {ratios}; "
          f"strict two-source interval verified at a {b.bit_length()}-bit b", flush=True)
    if size == 316:
        split_binary(components,support)


if __name__ == "__main__":
    rows = json.loads((HERE/"Erdos1052H2-frontiers.json").read_text())["131071"]
    cutoff = 1 + (24936 << 1000)
    assert rows[305][0] < cutoff <= rows[306][0]
    replay(rows, 306, [(204, 234, 39), (247, 49, 42)])
    assert len(rows) == 316
    replay(rows, 316, [(206, 144, 67), (283, 108, 3)])
