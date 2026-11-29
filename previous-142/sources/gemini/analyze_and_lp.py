from pathlib import Path
import time
from ortools.linear_solver import pywraplp
from ortools.sat.python import cp_model

base = Path('/home/miste/lefttosolve/open-math-agents/.oma/142')
bounds = {}
for line in (base / 'b003004.txt').read_text().splitlines():
    if line and line[0].isdigit():
        k, v = map(int, line.split())
        bounds[k] = v

def check_5ap_free(S, N):
    Sset = set(S)
    assert all(1 <= x <= N for x in Sset)
    for d in range(1, (N - 1)//4 + 1):
        for a in range(1, N - 4*d + 1):
            if all((a + j*d) in Sset for j in range(5)):
                return False, (a, d)
    return True, None

print("=== WITNESS ANALYSIS ===")
for fname, N in [('witness116.txt', 116), ('local118-69.txt', 118), ('local119-69.txt', 119), ('local120-70.txt', 120)]:
    p = base / fname
    if not p.exists(): continue
    S = sorted(map(int, p.read_text().split()))
    ok, bad = check_5ap_free(S, N)
    mod5 = [sum(1 for x in S if x % 5 == r) for r in range(5)]
    refl = {N + 1 - x for x in S}
    sym = len(set(S) & refl)
    best117 = max(sum(1 for x in S if s <= x < s + 117) for s in range(1, max(2, N - 117 + 2)))
    print(f"{fname}: N={N}, |S|={len(S)}, valid={ok}, mod5={mod5}, sym_overlap={sym}/{len(S)}, best_117_window={best117}")

print("\n=== AVAILABLE OR-TOOLS SOLVERS ===")
for name in ['GLOP', 'PDLP', 'CLP', 'CBC', 'SCIP', 'HIGHS', 'HIGHS_LP', 'SAT', 'BOP']:
    s = pywraplp.Solver.CreateSolver(name)
    print(f"  {name}: {'YES' if s else 'no'}")

print("\n=== LP RELAXATION FOR N=117 ===")
def run_lp(N, use_r5_cuts=True, force_endpoints=True, use_ap_r5_cuts=True):
    t0 = time.time()
    solver = pywraplp.Solver.CreateSolver('GLOP')
    x = [None] + [solver.NumVar(0.0, 1.0, f'x{i}') for i in range(1, N + 1)]
    if force_endpoints and N == 117:
        for i in [1, 2, 116, 117]:
            x[i].SetLb(1.0)
    n_ap = 0
    for d in range(1, (N - 1)//4 + 1):
        for a in range(1, N - 4*d + 1):
            solver.Add(sum(x[a + j*d] for j in range(5)) <= 4)
            n_ap += 1
    n_cuts = 0
    if use_r5_cuts:
        tight_L = []
        for L in range(6, min(N, 116)):
            b = bounds[L]
            if b == bounds[L-1] + 1:
                continue
            if L + 1 in bounds and bounds[L+1] == b:
                continue
            tight_L.append(L)
        if 115 <= N - 1 and 115 not in tight_L:
            tight_L.append(115)
        for L in tight_L:
            b = bounds[L]
            max_d = (N - 1)//(L - 1) if use_ap_r5_cuts else 1
            for d in range(1, max_d + 1):
                for a in range(1, N - (L - 1)*d + 1):
                    solver.Add(sum(x[a + j*d] for j in range(L)) <= b)
                    n_cuts += 1
    solver.Maximize(sum(x[1:]))
    status = solver.Solve()
    val = solver.Objective().Value() if status == pywraplp.Solver.OPTIMAL else None
    print(f"LP(N={N}, r5={use_r5_cuts}, ap_r5={use_ap_r5_cuts}, force={force_endpoints}): obj={val:.6f} (n_ap={n_ap}, n_cuts={n_cuts}, {time.time()-t0:.2f}s)")
    return val

run_lp(117, use_r5_cuts=False, force_endpoints=False)
run_lp(117, use_r5_cuts=True, force_endpoints=False, use_ap_r5_cuts=False)
run_lp(117, use_r5_cuts=True, force_endpoints=True, use_ap_r5_cuts=True)
run_lp(115, use_r5_cuts=True, force_endpoints=False, use_ap_r5_cuts=True)

print("\n=== PALINDROMIC EXACT CHECK FOR N=117 ===")
t0 = time.time()
model = cp_model.CpModel()
y = [None] + [model.new_bool_var(f'y{i}') for i in range(1, 60)]
def xv(i):
    return y[i] if i <= 59 else y[118 - i]

for d in range(1, 116//4 + 1):
    for a in range(1, 117 - 4*d + 1):
        vars5 = [xv(a + j*d) for j in range(5)]
        uniq = list({v.index: v for v in vars5}.values())
        model.add_bool_or([~v for v in uniq])

total = 2 * sum(y[1:59]) + y[59]
model.maximize(total)
solver = cp_model.CpSolver()
solver.parameters.num_search_workers = 8
solver.parameters.max_time_in_seconds = 30
st = solver.solve(model)
print(f"Palindromic N=117: status={solver.status_name(st)}, best={solver.objective_value}, bound={solver.best_objective_bound}, time={time.time()-t0:.2f}s")
if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
    S = [i for i in range(1, 118) if solver.value(xv(i))]
    ok, bad = check_5ap_free(S, 117)
    print(f"  |S|={len(S)}, valid={ok}, S={S}")
