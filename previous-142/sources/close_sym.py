from pathlib import Path
from ortools.sat.python import cp_model
from itertools import product
def test(center,pairs,seconds):
    N=117
    c=59
    m=cp_model.CpModel()
    x=[None]+[m.new_bool_var(f'x{i}') for i in range(1,118)]
    m.add(sum(x[1:])==69)
    for i in (1,2,116,117):m.add(x[i]==1)
    for d in range(1,30):
        for a in range(1,118-4*d):m.add_bool_or([~x[a+k*d] for k in range(5)])
    m.add(x[59]==center)
    y=[]
    for i in range(1,59):
        both=m.new_bool_var(f'p{i}')
        m.add_min_equality(both,[x[c-i],x[c+i]])
        y.append(both)
    m.add(sum(y)==pairs)
    # Use the published upper bounds on contiguous windows (endpoints also follow from r5(115)=67).
    tab={int(l.split()[0]):int(l.split()[1]) for l in Path("b003004.txt").read_text().splitlines() if l and l[0].isdigit()}
    for l,b in tab.items():
        if l<6 or b==tab[l-1]+1 or b==tab.get(l+1):continue
        for a in range(1,119-l):m.add(sum(x[a:a+l])<=b)
    sol=cp_model.CpSolver();sol.parameters.max_time_in_seconds=seconds;sol.parameters.num_search_workers=3
    status=sol.solve(m)
    print(center,pairs,sol.status_name(status),sol.wall_time,flush=True)
    if status in (cp_model.OPTIMAL,cp_model.FEASIBLE):
        W=[i for i in range(1,118) if sol.value(x[i])]
        assert len(W)==69 and not any(all(a+j*d in W for j in range(5)) for d in range(1,30) for a in range(1,118-4*d))
        Path('close117.txt').write_text(' '.join(map(str,W)))
        return True
for c,p,t in [(0,34,120),(1,33,120),(0,33,120)]:
    if test(c,p,t):break
