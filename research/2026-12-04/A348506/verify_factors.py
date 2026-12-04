"""Independently verify completeness, prime powers and recomposition of the factor database."""
import subprocess
import sys
from pathlib import Path
from math import isqrt,prod
from local_factors import rows,ratio

path=Path(sys.argv[1])
db=rows(path)
limit=300000
sieve=bytearray([1])*(limit+1); sieve[0:2]=b'\0\0'
for p in range(2,isqrt(limit)+1):
    if sieve[p]:
        for j in range(p*p,limit+1,p):sieve[j]=0
expected={(p,e) for p in range(2,limit+1) if sieve[p] for e in range(2,1+(26 if p<=43 else 18 if p<=200 else 10 if p<=1500 else 7 if p<=15000 else 3))}
assert set(db)==expected
factors=set()
for key,row in db.items():
    R=ratio(*key)
    assert all(v!=0 and q>=2 for q,v in row.items())
    assert R.numerator==prod(q**v for q,v in row.items() if v>0)
    assert R.denominator==prod(q**(-v) for q,v in row.items() if v<0)
    factors.update(row)
out=Path(sys.argv[2])
# Individual input lines avoid default GP parser line limits.
with out.open('w',newline='\n') as gp:
    gp.write('count=0;\n')
    factorlist=sorted(factors)
    for start in range(0,len(factorlist),100):
        gp.write('for(i=1,#(V='+str(factorlist[start:start+100])+'),if(!isprime(V[i]),error("factor is composite"));count++);\n')
    gp.write('print("proven prime factors: ",count);quit\n')
print(f'{len(expected)} distinct local factors, all exact recompositions verified. GP will check {len(factors)} distinct factor labels.')
