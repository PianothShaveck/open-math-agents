"""Resolve squarefree odd cores that survive the F_2 prefix filter by exact Newton/Mobius arithmetic."""
from collections import defaultdict
import argparse
from itertools import combinations
from math import prod
from pathlib import Path
import json
import os

def lower_and_exact(factors,cap):
    degree=prod(p-1 for p in factors)
    length=min(256, degree//2+1)
    while True:
        coefficients=[1]+[0]*(length-1)
        # Exact Euler product. Inverses are power series with constant term one.
        ds=[(1,(-1)**len(factors))]
        for p in factors:
            ds.extend([(d*p,-m) for d,m in ds if d*p<length])
        for d,m in ds:
            if d>=length:continue
            if m==1:
                for j in range(length-1,d-1,-1): coefficients[j]-=coefficients[j-d]
            else:
                for j in range(d,length): coefficients[j]+=coefficients[j-d]
        lower=2*sum(v!=0 for v in coefficients)
        if length==degree//2+1: lower-=int(coefficients[-1]!=0)
        if lower>cap or length==degree//2+1: return lower,length
        length=min(2*length,degree//2+1)

def verify_log(factors, weight):
    # Independent recurrence from the logarithmic derivative, for retained cores.
    from math import gcd
    n=prod(factors)
    d=prod(p-1 for p in factors)
    end=d//2
    coeff=[1]
    c=[0]
    for j in range(1,end+1):
        g=gcd(j,n)
        c.append(prod((p-1) if g%p==0 else -1 for p in factors))
        total=-sum(c[i]*coeff[j-i] for i in range(1,j+1))
        assert total%j==0
        coeff.append(total//j)
    assert 2*sum(v!=0 for v in coeff)-(coeff[-1]!=0)==weight

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("bound",type=int)
    parser.add_argument("--check-newton",action="store_true")
    args=parser.parse_args()
    base=Path(os.environ["CYCLOTOMIC_SWEEP_BUILD"])
    answer=defaultdict(list)
    checked=0; longest=0
    for line in (base/f"candidates-{args.bound}.txt").read_text().splitlines():
        factors=tuple(map(int,line.split()))
        w,length=lower_and_exact(factors,args.bound)
        longest=max(longest,length);checked+=1
        if w<=args.bound:
            answer[w].append(prod(factors))
            if args.check_newton: verify_log(factors,w)
    answer[2].append(1)
    missing=[k for k in range(3,args.bound+1,2) if k not in answer]
    out=dict(bound=args.bound,prime_squarefree_odd_cores={k:sorted(v) for k,v in sorted(answer.items())},
             odd_weights_absent=missing,candidates_checked=checked,longest_exact_prefix=longest)
    (base/f"weights-through-{args.bound}.json").write_text(json.dumps(out,indent=2)+"\n")
    print("bound",args.bound,"missing",missing,"retained",sum(map(len,answer.values())),"length",longest,flush=True)
if __name__=="__main__":main()
