"""Two-colour path budgets at the thirteen saved cut-7 roots (no traversal)."""
from fractions import Fraction as F
from functools import cache
from itertools import product
from math import prod
from pathlib import Path
import json
from Erdos1052H3Branch18223 import possible_prime, valuation

def path_cap(q):
    return F(q+1,q-1)

def caps(row):
    X = sorted(row["X"])
    N = row["N"]
    components = {p:{p} for p in X}
    opened = set(X) - {5,13}
    for p in X:
        for d in X:
            if (p+1)%d == 0:
                opened.remove(d)
                components[p].update(components.pop(d))
    # First suppliers consume a nonempty block of ordinary opens. If a
    # previously unseen ordinary child also divides q+1 then q >= 2*D*N-1.
    @cache
    def block_cap(block):
        D = prod(block)
        first = 2*D*N-1
        power = 2*D
        while power-1 < first:
            candidate = power << max(0, (N//power).bit_length())
            while candidate-1 < first:
                q = candidate-1
                if q >= N and q not in X and possible_prime(q):
                    first = q
                    break
                candidate *= 2
            power *= 17
        return path_cap(first)

    @cache
    def packed(opens):
        if not opens:
            return F(1)
        pivot, *rest = opens
        best = packed(tuple(rest))
        for choices in product((False, True), repeat=len(rest)):
            block = (pivot, *(p for p, use in zip(rest, choices) if use))
            others = tuple(p for p, use in zip(rest, choices) if not use)
            best = max(best, block_cap(block)*packed(others))
        return best
    # Charge each possible fresh start below M once, then use the stock
    # fresh-start bound above M. No support extension is enumerated.
    M = N << 18
    fresh = F(1)
    power = 1
    while 2*power-1 < M:
        n = 2*power
        while n-1 < M:
            if n-1 >= N and possible_prime(n-1):
                fresh *= path_cap(n-1)
            n *= 2
        power *= 17
    j=1
    while 17**j <= M:
        j+=1
    fresh *= F(M+1,M-3)**j*F(17**j,17**j-3)
    weights={p:prod(F(d+1,d) for d in ds) for p,ds in components.items()}
    intervals=[]
    for choices in product((False,True),repeat=len(opened)):
        S={5,13}|{p for p,take in zip(sorted(opened),choices) if take}
        T=set(components)-S
        ws=prod(weights[p] for p in S)
        wt=prod(weights[p] for p in T)
        # hS, hT bound the costs of paths spending initial ordinary divisors.
        hs=(1+F(1,2**1698))*packed(tuple(sorted(S & opened)))
        ht=(1+F(1,17**512))*packed(tuple(sorted(T)))
        # The two fresh path budgets share a single multiplicative allowance.
        if 2 >= ws*wt*hs*ht*fresh:
            continue
        lo=max(ws,2/(wt*ht*fresh))
        hi=min(F(2)/wt,ws*hs*fresh)
        if lo < hi:
            # The exterior 17-root and its exterior child each spend a unit
            # at 2 in T. The two exterior binary roots spend two units in S.
            t_nodes = set().union(*(components[p] for p in T))
            s_nodes = set(X) - t_nodes
            amin = 2 + sum(valuation(p+1,2) for p in t_nodes)
            bmin = sum(valuation(p+1,17) for p in s_nodes)
            intervals.append((lo,hi,sorted(S),amin,bmin))
    return intervals

def run():
    rows=json.loads(Path(__file__).with_name("Erdos1052H3Branch18223-cut7.json").read_text())
    bands={r['root']:caps(r) for r in rows}
    # For fixed b the only possible a is bit_length(17**b)-1.
    # Directed fixed-point bounds certify all misses and strict hits.
    scale=1<<96
    def floor(x): return x.numerator//x.denominator
    def merge(z):
        result=[]
        for l,h in sorted(z):
            if result and l<=result[-1][1]+1:
                result[-1]=(result[-1][0],max(h,result[-1][1]))
            else: result.append((l,h))
        return result
    from bisect import bisect_right
    bounds={}
    for root,items in bands.items():
        bounds[root]=merge((floor(l*scale),floor(h*scale)) for l,h,*_ in items)
    # Interval arithmetic on normalized powers avoids constructing 17**b at every step.
    low=high=1<<192
    a=0
    for b in range(1,10000001):
        low*=17
        high*=17
        k=low.bit_length()-193
        assert high.bit_length()==low.bit_length()
        low=low>>k
        high=(high+(1<<k)-1)>>k
        a+=k
        L,H=low>>96,high>>96
        for root,windows in list(bounds.items()):
            i=bisect_right(windows,(H,2*scale))-1
            if i<0 or windows[i][1]<L: continue
            v=F(17**b,1<<a)
            for l,h,S,amin,bmin in bands[root]:
                if l<v<h and a>=amin and b>=bmin:
                    print(root,b,a,S,flush=True)
                    del bounds[root]
                    break
        if not bounds: return
    raise ValueError(list(bounds))
if __name__=='__main__':
    run()
