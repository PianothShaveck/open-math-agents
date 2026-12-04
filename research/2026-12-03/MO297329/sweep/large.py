"""For a prime p>k/2, a core is mp with m|p-1 or m|p+1 (singleton lemma)."""
from itertools import combinations
from math import prod,isqrt
from pathlib import Path
import sys
import os
k=int(sys.argv[1])
def isprime(n): return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
def subsets(f):
    for j in range(len(f)+1):
        for s in combinations(f,j):yield s
large=set()
for p in range(k//2+1,k+1):
    if not isprime(p): continue
    for v in (p-1,p+1):
        primes=[q for q in range(3,v+1,2) if q<p and v%q==0 and isprime(q)]
        for s in subsets(primes):large.add(s+(p,))
dst=Path(os.environ["CYCLOTOMIC_SWEEP_BUILD"]) / f"candidates-{k}.txt"
with dst.open("a") as out:
    for s in sorted(large):print(*s,file=out)
print("large-prime candidates",len(large))
