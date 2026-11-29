from ortools.sat.python import cp_model
from pathlib import Path
import sys
N=117
seed=set(map(int,Path('witness116.txt').read_text().split()))|{117}
bounds=dict(tuple(map(int,line.split())) for line in Path('b003004.txt').read_text().splitlines() if line and line[0].isdigit())
def search(max_edits,seconds):
    model=cp_model.CpModel()
    xs=[None]+[model.new_bool_var(f'x{i}') for i in range(1,N+1)]
    model.add(sum(xs[1:])==69)
    for i in [1,2,116,117]: model.add(xs[i]==1)
    for d in range(1,(N-1)//4+1):
        for a in range(1,N-4*d+1):
            model.add_bool_or([~xs[a+i*d] for i in range(5)])
    for length in range(6,116):
        bound=bounds[length]
        if bound==bounds[length-1]+1 or bounds.get(length+1)==bound: continue
        for d in range(1,(N-1)//(length-1)+1):
            for a in range(1,N-(length-1)*d+1):
                model.add(sum(xs[a:a+length*d:d]) <= bound)
    for i in range(1,N+1): model.add_hint(xs[i],int(i in seed))
    if max_edits: model.add(sum(xs[i] for i in seed)>=69-max_edits)
    solver=cp_model.CpSolver()
    solver.parameters.max_time_in_seconds=seconds
    solver.parameters.num_search_workers=4
    status=solver.solve(model)
    print(max_edits,solver.status_name(status),solver.wall_time,flush=True)
    if status in (cp_model.OPTIMAL,cp_model.FEASIBLE):
        answer=[i for i in range(1,N+1) if solver.value(xs[i])]
        assert len(answer)==69 and all(any(a+i*d not in answer for i in range(5)) for d in range(1,30) for a in range(1,N-4*d+1))
        Path('witness117.txt').write_text(' '.join(map(str,answer))+'\n')
        print(answer,flush=True)
        return True
for edits,time in [(2,20),(4,40),(8,60),(14,120),(0,180)]:
    if search(edits,time):break
