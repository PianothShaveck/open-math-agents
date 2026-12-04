"""Exact necessary-condition propagation and enumeration for balanced valuations."""
from collections import Counter, defaultdict
from functools import reduce
from fractions import Fraction
from math import gcd, prod
import sys
from local_factors import rows,ratio

def factors(x):
    fac=Counter()
    for q in range(2,x+1):
        while x%q==0:
            fac[q]+=1
            x//=q
    return fac

def prune(db, target):
    while True:
        pos=defaultdict(dict); neg=defaultdict(dict)
        for (p,e),row in db.items():
            for q,v in row.items():
                tab=(pos if v>0 else neg)[q]
                tab[p]=max(tab.get(p,0),abs(v))
        hi={q:sum(b.values()) for q,b in pos.items()}
        lo={q:-sum(b.values()) for q,b in neg.items()}
        if any(hi.get(q,0)<v or lo.get(q,0)>v for q,v in target.items()):
            return None
        keep={}
        for key,row in db.items():
            p,e=key
            if all(lo.get(q,0)+neg[q].get(p,0) <= target.get(q,0)-v <= hi.get(q,0)-pos[q].get(p,0) for q,v in row.items()):
                keep[key]=row
        if len(keep)==len(db):return db
        db=keep

def solve(db, target, chosen, stats):
    stats[0]+=1
    db=prune(db,target)
    if db is None:return
    stats[1]=max(stats[1],len(db))
    if not any(target.values()):
        yield tuple(chosen)
        # Every local ratio is strictly greater than 1.
        return
    candidates=[]
    for q,v in target.items():
        if v:
            seq=[(p,e) for (p,e),r in db.items() if r.get(q,0)*v>0]
            candidates.append(seq)
    cand=min(candidates,key=len)
    # First chosen provider partitions the solutions disjointly.
    for key in cand:
        p,e=key
        row=db[key]
        rest={k:r for k,r in db.items() if k[0]!=p}
        residual=target.copy()
        residual.subtract(row)
        yield from solve(rest,residual,chosen+[key],stats)
        db={k:r for k,r in db.items() if k!=key}

if __name__=='__main__':
    db=rows(sys.argv[1])
    bases={p for p,e in db}
    M=10**8
    # log(p/(p-1)) <= 1/(p-1). Sum rounded up before division.
    U=sum((M+p-2)//(p-1) for p in bases)
    # e < 3, hence global ratio < 3^ceil(U/M).
    limit=3**((U+M-1)//M)
    print('rows',len(db),'bases',len(bases),'log bound',U,'/',M,'integer upper',limit,flush=True)
    for c in range(2,limit+1):
        target=factors(c)
        db0=prune(db,target)
        if db0 is None:
            print(c,'impossible by peeling',flush=True)
            continue
        stats=[0,0]
        sol=list(solve(db0,target,[],stats))
        assert all(prod(ratio(*k) for k in support)==c for support in sol)
        print(c,len(db0),stats,sol,flush=True)
