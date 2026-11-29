from ortools.linear_solver import pywraplp
from fractions import Fraction
from itertools import combinations
from math import ceil,gcd
from functools import reduce, lru_cache
from pathlib import Path
import json
points=range(1,59)
base=set(frozenset(abs(a+i*d-59) for i in range(5))-{0} for d in range(1,30) for a in range(1,118-4*d))
edges=sorted((e for e in base if not any(f<e for f in base)),key=lambda e:(len(e),sorted(e)))
lp=pywraplp.Solver.CreateSolver('GLOP')
x={i:lp.NumVar(0,lp.infinity(),str(i)) for i in points}
constraints={}
def add(s,b):
 s=tuple(sorted(s))
 if s not in constraints or constraints[s][0]>b:
  constraints[s]=(b,lp.Add(sum(x[i] for i in s)<=b))
for i in points:add([i],1)
for e in edges:add(e,len(e)-1)
lp.Maximize(sum(x.values()))
@lru_cache(None)
def local_bound(s):
 inside=[e for e in edges if e.issubset(s)]
 if not inside:return len(s)
 e=min(inside,key=lambda e:len(e))
 return max(local_bound(tuple(i for i in s if i!=a)) for a in e)
for step in range(8):
 lp.Solve();val=lp.Objective().Value();print(step,val,flush=True)
 if val<33.999:break
 cand=[]
 for length in range(4,17):
  for d in range(1,58//(length-1)+1):
   for a in range(1,59-(length-1)*d):
    s=tuple(range(a,a+length*d,d))
    total=sum(x[i].solution_value() for i in s)
    if total<=len(s)-3.99 and length>12:continue
    if total<=len(s)-4.99:continue
    b=local_bound(s)
    if total-b>1e-6: cand.append((total-b,s,b))
 for _,s,b in sorted(cand,reverse=True)[:30]:add(s,b)
 if not cand:break
lp.Solve()
if lp.Objective().Value()<33.9999:
 out=[]; total=0
 for s,(b,c) in constraints.items():
  w=c.dual_value()
  if w<=1e-9:continue
  z=ceil(w*100000-1e-9)
  out.append([list(s),b,z]);total+=z*b
 coeff=[sum(z for s,b,z in out if i in s) for i in points]
 print('constraints',len(out),'min coefficient',min(coeff),'total rhs',total,'ratio',total/min(coeff),flush=True)
 assert total<34*min(coeff)
 Path('symmetric-dual.json').write_text(json.dumps(out))
