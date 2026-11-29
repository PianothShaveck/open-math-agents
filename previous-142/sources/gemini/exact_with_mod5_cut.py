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

N = 117
lean_L = [19, 23, 24, 44, 48, 69, 75, 94, 104, 108, 112, 115]
full_L = get_tight_lengths(115)

# 1. Check LP with c[r] >= 5 (and >= 6, >= 7)
for min_c in [0, 5, 6, 7, 8, 10, 12]:
    s = pywraplp.Solver.CreateSolver('GLOP')
    x = [None] + [s.NumVar(0.0, 1.0, f'x{i}') for i in range(1, N + 1)]
    for i in [1, 2, 116, 117]: x[i].SetLb(1.0)
    for d in range(1, (N - 1)//4 + 1):
        for a in range(1, N - 4*d + 1):
            s.Add(sum(x[a + j*d] for j in range(5)) <= 4)
    for L in full_L:
        b = bounds[L]
        for d in range(1, (N - 1)//(L - 1) + 1):
            for a in range(1, N - (L - 1)*d + 1):
                s.Add(sum(x[a + j*d] for j in range(L)) <= b)
    if min_c > 0:
        for r in range(5):
            s.Add(sum(x[i] for i in range(1, N + 1) if i % 5 == r) >= min_c)
    s.Maximize(sum(x[1:]))
    s.Solve()
    print(f"LP(min_c={min_c}): {s.Objective().Value():.6f}", flush=True)

# 2. CP-SAT with c[r] >= 5 and lean cuts vs full cuts
def run_cpsat(label, L_list, min_c, timeout=45):
    t0 = time.time()
    m = cp_model.CpModel()
    x = [None] + [m.new_bool_var(f'x{i}') for i in range(1, N + 1)]
    for i in [1, 2, 116, 117]: m.add(x[i] == 1)
    m.add(sum(x[1:]) == 69)
    # Reflection symmetry breaking
    m.add(sum(x[1:59]) >= sum(x[60:118]))
    # Mod-5 theorem cuts
    for r in range(5):
        m.add(sum(x[i] for i in range(1, N + 1) if i % 5 == r) >= min_c)
    for d in range(1, (N - 1)//4 + 1):
        for a in range(1, N - 4*d + 1):
            m.add_bool_or([~x[a + j*d] for j in range(5)])
    for L in L_list:
        b = bounds[L]
        for d in range(1, (N - 1)//(L - 1) + 1):
            for a in range(1, N - (L - 1)*d + 1):
                m.add(sum(x[a + j*d] for j in range(L)) <= b)
    solver = cp_model.CpSolver()
    solver.parameters.num_search_workers = 8
    solver.parameters.max_time_in_seconds = timeout
    st = solver.solve(m)
    print(f"CP-SAT [{label}]: {solver.status_name(st)} (branches={solver.num_branches}, conflicts={solver.num_conflicts}, time={time.time()-t0:.2f}s)", flush=True)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        S = [i for i in range(1, N + 1) if solver.value(x[i])]
        print("  FOUND 69-SET:", S, flush=True)
        (base / 'gemini' / 'witness117-69-ge5.txt').write_text(' '.join(map(str, S)) + '\n')

run_cpsat("min_c>=5 lean_L", lean_L, 5, timeout=35)
run_cpsat("min_c>=5 full_L", full_L, 5, timeout=35)

# 3. Also test SCIP with lean_L and min_c >= 5!
t0 = time.time()
s = pywraplp.Solver.CreateSolver('SCIP')
s.SetTimeLimit(35000)
x = [None] + [s.BoolVar(f'x{i}') for i in range(1, N + 1)]
for i in [1, 2, 116, 117]: x[i].SetLb(1)
s.Add(sum(x[1:]) == 69)
s.Add(sum(x[1:59]) >= sum(x[60:118]))
for r in range(5):
    s.Add(sum(x[i] for i in range(1, N + 1) if i % 5 == r) >= 5)
for d in range(1, (N - 1)//4 + 1):
    for a in range(1, N - 4*d + 1):
        s.Add(sum(x[a + j*d] for j in range(5)) <= 4)
for L in lean_L:
    b = bounds[L]
    for d in range(1, (N - 1)//(L - 1) + 1):
        for a in range(1, N - (L - 1)*d + 1):
            s.Add(sum(x[a + j*d] for j in range(L)) <= b)
st = s.Solve()
print(f"SCIP [min_c>=5 lean_L]: status={st}, nodes={s.nodes()}, time={time.time()-t0:.2f}s", flush=True)
