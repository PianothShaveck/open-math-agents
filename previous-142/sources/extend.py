from pathlib import Path
from itertools import combinations
w=set(map(int,Path("witness116.txt").read_text().split()))
def extend(S,N,removed):
    edges=[tuple(a+i*d for i in range(5)) for d in range(1,(N-1)//4+1) for a in range(1,N-4*d+1)]
    universe=set(range(1,N+1))
    # A prospective new point is blocked by each original progression in which it alone is missing.
    blockers={x:[] for x in universe-S}
    for e in edges:
        missing=set(e)-S
        if len(missing)==1: blockers[next(iter(missing))].append(set(e)&S)
    for holes in combinations(sorted(S),removed):
        h=set(holes)
        candidates=[x for x,B in blockers.items() if all(b&h for b in B)]
        for added in combinations(candidates,removed+1):
            new=(S-h)|set(added)
            if all(any(x not in new for x in e) for e in edges):
                return new
for N in range(117,124):
    best=None
    for base in (w,{117-x for x in w}):
        for shift in range(N-116+1):
            S={i+shift for i in base}
            for d in (0,1,2):
                best=extend(S,N,d)
                if best: break
            if best:break
        if best:break
    if best:
        print(N,len(best), sorted(best),flush=True)
        Path(f'lower{N}.txt').write_text(' '.join(map(str,sorted(best)))+'\n')
