from ortools.sat.python import cp_model
from pathlib import Path
from itertools import product
def solve(radius, count, center=True):
    n=2*radius+1; c=radius+1
    m=cp_model.CpModel()
    x=[None]+[m.new_bool_var(str(i)) for i in range(1,radius+1)]
    seen=set()
    for d in range(1,(n-1)//4+1):
        for a in range(1,n-4*d+1):
            row={abs(a+j*d-c) for j in range(5)}
            if not center and 0 in row:continue
            row=tuple(sorted(row-{0}))
            if row in seen:continue
            seen.add(row);m.add_bool_or([~x[i] for i in row])
    m.add(sum(x[1:])>=count)
    sol=cp_model.CpSolver();sol.parameters.max_time_in_seconds=60;sol.parameters.num_search_workers=2
    ans=sol.solve(m)
    print(radius,count,center,sol.status_name(ans),sol.wall_time,flush=True)
    if ans in (cp_model.OPTIMAL,cp_model.FEASIBLE):
        S=[j for j in range(1,n+1) if (center if j==c else sol.value(x[abs(j-c)]))]
        assert not any(all(a+i*d in S for i in range(5)) for d in range(1,(n-1)//4+1) for a in range(1,n-4*d+1))
        Path(f'sym{n}-{len(S)}.txt').write_text(' '.join(map(str,S)))
for args in [(58,33),(58,32),(58,34,False),(59,34),(60,34)]:solve(*args)
