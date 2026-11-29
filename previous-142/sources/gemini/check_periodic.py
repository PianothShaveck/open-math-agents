import time
from ortools.sat.python import cp_model

N = 117
t0 = time.time()
best_overall = (0, None, None)

for P in range(29, 75):
    m = cp_model.CpModel()
    y = [m.new_bool_var(f'y{i}') for i in range(P)]
    def xv(i): return y[(i - 1) % P]
    for d in range(1, (N - 1)//4 + 1):
        for a in range(1, N - 4*d + 1):
            vs = [xv(a + j*d) for j in range(5)]
            uniq = list({v.index: v for v in vs}.values())
            m.add_bool_or([~v for v in uniq])
    # weights: how many times residue r appears in 1..117
    w = [0] * P
    for i in range(1, N + 1):
        w[(i - 1) % P] += 1
    m.maximize(sum(w[r] * y[r] for r in range(P)))
    solver = cp_model.CpSolver()
    solver.parameters.num_search_workers = 8
    solver.parameters.max_time_in_seconds = 3.0
    st = solver.solve(m)
    val = int(solver.objective_value) if st in (cp_model.OPTIMAL, cp_model.FEASIBLE) else -1
    bnd = int(solver.best_objective_bound)
    if val >= 65 or val >= best_overall[0]:
        print(f"P={P:2d}: status={solver.status_name(st):8s} best={val} bound={bnd}", flush=True)
    if val > best_overall[0]:
        S = [i for i in range(1, N + 1) if solver.value(xv(i))]
        best_overall = (val, P, S)
    if val >= 69:
        print("FOUND >=69 PERIODIC!", P, S, flush=True)
        break

print(f"Done periodic scan P=29..74 in {time.time()-t0:.2f}s. Best={best_overall[0]} at P={best_overall[1]}")
if best_overall[2]:
    S = best_overall[2]
    mod5 = [sum(1 for x in S if x % 5 == r) for r in range(5)]
    print(f"  Best periodic S (size {len(S)}, mod5={mod5}): {S}")
