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

def get_tight_lengths(max_L):
    res = []
    for L in range(6, max_L + 1):
        b = bounds[L]
        if b == bounds[L-1] + 1:
            continue
        if L + 1 <= max_L and bounds[L+1] == b:
            continue
        res.append(L)
    return res

# 1. Exact palindromic check for N=117 WITH r5 cuts
print("=== 1. PALINDROMIC N=117 WITH r5 CUTS ===")
t0 = time.time()
N = 117
model = cp_model.CpModel()
y = [None] + [model.new_bool_var(f'y{i}') for i in range(1, 60)]
def xv(i): return y[i] if i <= 59 else y[118 - i]

for i in [1, 2]:
    model.add(y[i] == 1)
for d in range(1, (N - 1)//4 + 1):
    for a in range(1, N - 4*d + 1):
        vars5 = [xv(a + j*d) for j in range(5)]
        uniq = list({v.index: v for v in vars5}.values())
        model.add_bool_or([~v for v in uniq])
for L in get_tight_lengths(115):
    b = bounds[L]
    for d in range(1, (N - 1)//(L - 1) + 1):
        for a in range(1, N - (L - 1)*d + 1):
            model.add(sum(xv(a + j*d) for j in range(L)) <= b)

model.add(2 * sum(y[1:59]) + y[59] >= 69)
solver = cp_model.CpSolver()
solver.parameters.num_search_workers = 8
solver.parameters.max_time_in_seconds = 30
st = solver.solve(model)
print(f"Palindromic N=117 >=69: status={solver.status_name(st)}, time={time.time()-t0:.2f}s")

# 2. Test LP with ALL r5 cuts including non-tight or check what happens with branch-on-mod5 / MIP (HIGHS & SCIP)
# Let's first test HIGHS and SCIP on a calibration instance: N=104 (prove <= 64 using r5(<=94)) and N=117 (target=69)
def test_mip(solver_name, N, target, max_L, timeout=20, force_117=False):
    t0 = time.time()
    solver = pywraplp.Solver.CreateSolver(solver_name)
    solver.SetTimeLimit(int(timeout * 1000))
    if solver_name == 'HIGHS':
        solver.SetNumThreads(4)
    x = [None] + [solver.BoolVar(f'x{i}') for i in range(1, N + 1)]
    if force_117 and N == 117:
        for i in [1, 2, 116, 117]:
            x[i].SetLb(1)
    # Reflection symmetry breaking: left half >= right half
    half = N // 2
    solver.Add(sum(x[1:half+1]) >= sum(x[N-half+1:N+1]))
    # 5-APs
    for d in range(1, (N - 1)//4 + 1):
        for a in range(1, N - 4*d + 1):
            solver.Add(sum(x[a + j*d] for j in range(5)) <= 4)
    # r5 cuts (d=1 intervals first, plus d>=2)
    for L in get_tight_lengths(max_L):
        b = bounds[L]
        for d in range(1, (N - 1)//(L - 1) + 1):
            for a in range(1, N - (L - 1)*d + 1):
                solver.Add(sum(x[a + j*d] for j in range(L)) <= b)
    solver.Add(sum(x[1:]) >= target)
    solver.Maximize(sum(x[1:]))
    st = solver.Solve()
    status_map = {
        pywraplp.Solver.OPTIMAL: 'OPTIMAL',
        pywraplp.Solver.FEASIBLE: 'FEASIBLE',
        pywraplp.Solver.INFEASIBLE: 'INFEASIBLE',
        pywraplp.Solver.NOT_SOLVED: 'NOT_SOLVED',
    }
    st_name = status_map.get(st, str(st))
    obj = solver.Objective().Value() if st in (pywraplp.Solver.OPTIMAL, pywraplp.Solver.FEASIBLE) else None
    bnd = solver.Objective().BestBound() if hasattr(solver.Objective(), 'BestBound') else None
    print(f"{solver_name} N={N} >= {target} (cuts<={max_L}): {st_name}, obj={obj}, bound={bnd}, nodes={solver.nodes()}, time={time.time()-t0:.2f}s", flush=True)

print("\n=== 2. CALIBRATION: N=95 >= 65 (true max 64, cuts<=94) ===")
test_mip('HIGHS', 95, 65, 94, timeout=15)
test_mip('SCIP', 95, 65, 94, timeout=15)

print("\n=== 3. CALIBRATION: N=115 >= 68 (true max 67, cuts<=112) ===")
test_mip('HIGHS', 115, 68, 112, timeout=20)
test_mip('SCIP', 115, 68, 112, timeout=20)

print("\n=== 4. TARGET: N=117 >= 69 (cuts<=115, forced endpoints) ===")
test_mip('HIGHS', 117, 69, 115, timeout=30, force_117=True)
test_mip('SCIP', 117, 69, 115, timeout=30, force_117=True)
