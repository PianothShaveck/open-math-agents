"""Exact valuation-aware terminal tests for the 18223 support. Probable primes are retained."""
from collections import Counter
from functools import cache
from math import prod
from pathlib import Path
import re
import sys

BASE = (3, 5, 7, 13, 67, 2311, 8191, 16381, 18223)

def valuation(n, p):
    a = 0
    while n % p == 0:
        a += 1
        n //= p
    return a

@cache
def possible_prime(n):
    return n >= 2 and all(n == p or n % p for p in (2,3,5,7,11,13,17,19,23,29,31,37)) and pow(2,n-1,n)==1 and pow(3,n-1,n)==1

def search(start, window, cap, fixed_e=None, *, on_frontier=None, excluded=frozenset({4621})):
    counts = Counter()
    ranges = {}
    def record(key, value):
        a,b = ranges.get(key,(value,value))
        ranges[key] = min(a,value),max(b,value)
    def walk(X, O, N, U, S, D, m, e):
        counts["visited"] += 1
        if S >= 2*D:
            counts["over"] += 1
            return
        emin = 512*max(1,(e+511)//512)
        while S >= (2*D-S)*17**emin:
            emin += 512
        if fixed_e is not None:
            if fixed_e < emin or fixed_e % 512 != 0:
                counts['exponent excluded'] += 1
                return
            emin = fixed_e
        mmin = max(1698,m)
        while S >= (2*D-S)*(1<<mmin):
            mmin += 1
        mmin += (6-mmin)%12
        j=1
        while 17**j<=N:
            j+=1
        a=S*(N+1)**(len(O)+j)*17**j
        b=2*D*(N-1)**len(O)*(N-3)**j*(17**j-3)
        if ((1<<mmin)+1)*(17**emin+1)*a < (1<<mmin)*17**emin*b:
            counts["under"] += 1
            return
        if N>=cap:
            counts["open"] += 1
            if on_frontier is not None:
                on_frontier(X,O,N,U,S,D,m,e)
            record("e consumed",e);record("minimum e",emin)
            record("remaining at minimum e",emin-e)
            return
        divisors=[1]
        for q in O:
            divisors += [q*d for d in divisors if q*d<=N]
        live=set()
        for d in divisors:
            while d<=N:
                q=(d<<(N//d).bit_length())-1
                if q+1<2*N and q not in X and q not in U and (q>=73951 or (q+1)%2311) and possible_prime(q):
                    live.add(q)
                d*=17
        for q in sorted(live):
            walk(X+(q,),tuple(p for p in O if (q+1)%p)+(q,),q,U,S*(q+1),D*q,m+valuation(q+1,2),e+valuation(q+1,17))
            U=U|{q}
        walk(X,O,2*N-1,U,S,D,m,e)
    O=tuple(p for p in start if p not in (5,13) and all((q+1)%p for q in start))
    walk(start,O,window,excluded,prod(q+1 for q in start),prod(start),sum(valuation(q+1,2) for q in start),sum(valuation(q+1,17) for q in start))
    if on_frontier is None:
        print("counts",dict(counts),"frontier ranges",ranges,flush=True)
    return counts

if __name__=="__main__":
    if sys.argv[1]=="prefix":
        data=Path(__file__).with_name("Erdos1052H3Branch18223-audit.gp").read_text()
        X=tuple(map(int,re.findall(r"\d+",data.split("my(X = [")[1].split("]);")[0])))
        search(X,X[-1],int(sys.argv[2]),int(sys.argv[3]) if len(sys.argv)>3 else None)
    else:
        search(BASE,3899,int(sys.argv[2]),int(sys.argv[3]) if len(sys.argv)>3 else None)


