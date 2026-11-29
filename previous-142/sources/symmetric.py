from ortools.sat.python import cp_model
from ortools.linear_solver import pywraplp
from pathlib import Path
n=117
center=59
def half(x): return abs(x-center)
edges=set(frozenset(half(a+i*d) for i in range(5))-{0} for d in range(1,30) for a in range(1,118-4*d))
edges=[e for e in edges if not any(e2<e for e2 in edges)]
print('edges',len(edges),flush=True)
bounds=dict(tuple(map(int,line.split())) for line in Path('b003004.txt').read_text().splitlines() if line and line[0].isdigit())
for use_bounds in (False,True):
 lp=pywraplp.Solver.CreateSolver('GLOP')
 x=[lp.NumVar(0,1,str(i)) for i in range(59)]
 for e in edges: lp.Add(sum(x[i] for i in e)<=len(e)-1)
 model=cp_model.CpModel()
 y=[model.new_bool_var(str(i)) for i in range(59)]
 for e in edges:model.add_bool_or([~y[i] for i in e])
 if use_bounds:
  for length,upper in bounds.items():
   if length<6 or bounds.get(length+1)==upper or upper==bounds[length-1]+1:continue
   for d in range(1,(n-1)//(length-1)+1):
    for a in range(1,n-(length-1)*d+1):
     sites=[half(a+j*d) for j in range(length)]
     lp.Add(sum(x[i] if i else 1 for i in sites)<=upper)
     model.add(sum(y[i] if i else 1 for i in sites)<=upper)
 lp.Maximize(sum(x[1:]))
 lp.Solve()
 print('tabulated bounds',use_bounds,'LP upper',lp.Objective().Value(),flush=True)
 model.add(sum(y[1:])>=34)
 solver=cp_model.CpSolver()
 solver.parameters.num_search_workers=2
 solver.parameters.max_time_in_seconds=45
 status=solver.solve(model)
 print('reflection-symmetric N=117 size>=69 including midpoint',solver.status_name(status),solver.wall_time,flush=True)
 if status in (cp_model.FEASIBLE,cp_model.OPTIMAL):
  witness=[v for v in range(1,118) if half(v)==0 or solver.value(y[half(v)])]
  print(witness,flush=True)
  Path('symmetric117.txt').write_text(' '.join(map(str,witness))+'\n')
