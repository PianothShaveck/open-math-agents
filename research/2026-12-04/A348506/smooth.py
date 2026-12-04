"""Enumerate every integer ratio on prescribed prime support, without an exponent bound."""
from fractions import Fraction as F
from functools import lru_cache
from math import prod
from sys import argv
from time import monotonic

@lru_cache(maxsize=16384)
def R(p,e):
    return F(p**(e+1)-1,(p-1)*(p**e+1))

def power_exponent(p,x):
    if x<1:return None
    e=0
    while x%p==0:
        x//=p; e+=1
    return e if x==1 else None

def exact_last(p,C):
    # R(p,e)=C has at most one solution. Cross-multiply to solve for p^e.
    A,B=C.numerator,C.denominator
    den=p*B-(p-1)*A
    if den<=0:return None
    power,rem=divmod((p-1)*A+B,den)
    return None if rem else power_exponent(p,power)

def solve(C,active,sol):
    global nodes
    nodes+=1
    lower=prod(R(p,e) for p,e in active)
    if lower==C:
        yield sol+list(active)
        return
    if lower>C or prod(F(p,p-1) for p,e in active)<=C:return
    if len(active)==1:
        p,e=active[0]; n=exact_last(p,C)
        if n is not None and n>=e:yield sol+[(p,n)]
        return
    # Every exponent above its cutoff would already give a product > C.
    # Split by the first exponent below its cutoff, retaining disjoint boxes.
    step=1
    while prod(R(p,max(e,step)) for p,e in active)<=C:step*=2
    low=step//2+1; hi=step
    while low<hi:
        mid=(low+hi)//2
        if prod(R(p,max(e,mid)) for p,e in active)>C:hi=mid
        else:low=mid+1
    cut=low
    prior=[]
    for idx,(p,e) in enumerate(active):
        tail=prior+list(active[idx+1:])
        bottom=prod(R(q,y) for q,y in tail)
        top=prod(F(q,q-1) for q,y in tail)
        for i in range(e,cut):
            target=C/R(p,i)
            if target<bottom:break
            if target<top:yield from solve(target,tail,sol+[(p,i)])
        prior.append((p,max(e,cut)))

if __name__=='__main__':
    bases=tuple(map(int,argv[1:]))
    U=prod(F(p,p-1) for p in bases)
    start=monotonic()
    for c in range(2,(U.numerator-1)//U.denominator+1):
        nodes=0
        solutions=list(solve(F(c),[(p,1) for p in bases],[]))
        cores=[prod(p**e for p,e in s if e>1) for s in solutions]
        assert all(prod(R(p,e) for p,e in s)==c for s in solutions)
        print('primes',bases,'ratio',c,'cores',cores,'nodes',nodes,'seconds',round(monotonic()-start,1),flush=True)
