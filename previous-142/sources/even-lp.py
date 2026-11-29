# Produce an exact LP-based proof tree for the symmetric 117 case.
from ortools.linear_solver import pywraplp
from pathlib import Path
from fractions import Fraction
from math import lcm,ceil
import json
from functools import lru_cache
sites=frozenset(range(1,59))
all_edges=set(frozenset(abs(a+i*d-59) for i in range(5))-{0} for d in range(1,30) for a in range(1,118-4*d) if 59 not in [a+j*d for j in range(5)])
edges=sorted((e for e in all_edges if not any(f<e for f in all_edges)),key=lambda e:(len(e),sorted(e)))
rows=[(frozenset([i]),1) for i in range(1,59)]+[(e,len(e)-1) for e in edges]
counts=[0,0]
def solve(yes,no,output=False):
 free=sites-yes-no
 lp=pywraplp.Solver.CreateSolver('GLOP')
 x={i:lp.NumVar(0,lp.infinity(),str(i)) for i in free}
 cs=[]
 for idx,(s,b) in enumerate(rows):
  rhs=b-len(s&yes)
  if rhs<0:return -10000, {'conflict':idx}
  rem=s&free
  if not rem or (len(s)>1 and rhs>=len(rem)):continue
  c=lp.RowConstraint(-lp.infinity(),rhs,'')
  for i in rem:c.SetCoefficient(x[i],1)
  cs.append((idx,rem,rhs,c))
 for v in x.values():lp.Objective().SetCoefficient(v,1)
 lp.Objective().SetMaximization()
 assert lp.Solve()==lp.OPTIMAL
 val=lp.Objective().Value()+len(yes)
 if val<35-1e-7:
  if not output: return val,None
  rweights=[(idx,Fraction(c.dual_value()).limit_denominator(1000000)) for idx,s,b,c in cs if c.dual_value()>1e-9]
  den=lcm(*(w.denominator for _,w in rweights))
  weights=[(idx,int(w*den)) for idx,w in rweights]
  coeff={i:0 for i in free}
  rhs=0
  for idx,w in weights:
   s,b=rows[idx]
   for i in s&free: coeff[i]+=w
   rhs+=w*(b-len(s&yes))
  assert rhs<(35-len(yes))*min(coeff.values())
  return val,{'weights':weights}
 return val,[i for i in free if 1e-5<x[i].solution_value()<0.99999]
def tree(yes,no):
 val,data=solve(yes,no,True)
 if val<35-1e-7:
  counts[1]+=1
  return data
 scores=[]
 for i in data:
  a,_=solve(yes|{i},no)
  b,_=solve(yes,no|{i})
  scores.append((max(a,b),min(a,b),i))
 if not scores:raise RuntimeError('integral feasible point')
 _,_,i=min(scores)
 counts[0]+=1
 print('branch',counts,len(yes)+len(no),i,val,flush=True)
 return {'split':i,'in':tree(yes|{i},no),'out':tree(yes,no|{i})}
print('LP root',solve(frozenset(),frozenset())[0],flush=True)
raise SystemExit
out=tree(frozenset(),frozenset())
Path('branch-certificate.json').write_text(json.dumps({'rows':[sorted(s) for s,b in rows],'tree':out},separators=(',',':')))
print('finished',counts,flush=True)
