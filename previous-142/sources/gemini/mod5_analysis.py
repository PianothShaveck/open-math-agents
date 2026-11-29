from pathlib import Path
import time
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

# 1. Count all 5-AP-free sets of size 17 in [1,24] and size 16 in [1,23]
def count_optimal(M, target):
    model = cp_model.CpModel()
    x = [None] + [model.new_bool_var(f'x{i}') for i in range(1, M + 1)]
    for d in range(1, (M - 1)//4 + 1):
        for a in range(1, M - 4*d + 1):
            model.add_bool_or([~x[a + j*d] for j in range(5)])
    model.add(sum(x[1:]) == target)
    sols = []
    class CB(cp_model.CpSolverSolutionCallback):
        def on_solution_callback(self):
            sols.append([i for i in range(1, M + 1) if self.value(x[i])])
    solver = cp_model.CpSolver()
    solver.parameters.enumerate_all_solutions = True
    solver.solve(model, CB())
    return sols

s24 = count_optimal(24, 17)
s23 = count_optimal(23, 16)
print(f"Optimal 17-sets in [1,24]: count={len(s24)}")
for s in s24[:10]:
    print(" ", s)
print(f"Optimal 16-sets in [1,23]: count={len(s23)}")

# Check intersection of all 17-sets in [1,24]
if s24:
    forced24 = set(s24[0])
    for s in s24[1:]: forced24 &= set(s)
    never24 = set(range(1, 25))
    for s in s24: never24 -= set(s)
    print(f"  [1,24] size 17 forced IN: {sorted(forced24)}, forced OUT: {sorted(never24)}")

# 2. Check exact CP-SAT for N=117, size 69 under specific mod-5 class upper bounds
def test_mod5_case(name, extra_fn, timeout=25):
    t0 = time.time()
    N = 117
    model = cp_model.CpModel()
    x = [None] + [model.new_bool_var(f'x{i}') for i in range(1, N + 1)]
    for i in [1, 2, 116, 117]:
        model.add(x[i] == 1)
    for d in range(1, (N - 1)//4 + 1):
        for a in range(1, N - 4*d + 1):
            model.add_bool_or([~x[a + j*d] for j in range(5)])
    for L in get_tight_lengths(115):
        b = bounds[L]
        for d in range(1, (N - 1)//(L - 1) + 1):
            for a in range(1, N - (L - 1)*d + 1):
                model.add(sum(x[a + j*d] for j in range(L)) <= b)
    model.add(sum(x[1:]) == 69)
    c = [sum(x[i] for i in range(1, N + 1) if i % 5 == r) for r in range(5)]
    extra_fn(model, x, c)
    solver = cp_model.CpSolver()
    solver.parameters.num_search_workers = 8
    solver.parameters.max_time_in_seconds = timeout
    st = solver.solve(model)
    print(f"Case {name}: {solver.status_name(st)} ({time.time()-t0:.2f}s)", flush=True)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        S = [i for i in range(1, N + 1) if solver.value(x[i])]
        print("  FOUND 69-SET:", S, flush=True)
        (base / 'gemini' / 'witness117-69-cp.txt').write_text(' '.join(map(str, S)) + '\n')
        return True
    return False

print("\n=== MOD-5 STRUCTURAL CASES FOR N=117, |S|=69 ===")
# Note: max c = [16, 17, 17, 16, 16]
# Case 1: c[4] == 3 (forces c[0]=16, c[1]=17, c[2]=17, c[3]=16!)
test_mod5_case("c4 <= 3", lambda m, x, c: m.add(c[4] <= 3), timeout=15)
test_mod5_case("c0 <= 3", lambda m, x, c: m.add(c[0] <= 3), timeout=15)
test_mod5_case("c1 <= 4", lambda m, x, c: m.add(c[1] <= 4), timeout=15)
test_mod5_case("c4 <= 5", lambda m, x, c: m.add(c[4] <= 5), timeout=20)
test_mod5_case("c0 <= 5", lambda m, x, c: m.add(c[0] <= 5), timeout=20)
test_mod5_case("c4 == 4", lambda m, x, c: m.add(c[4] == 4), timeout=20)
test_mod5_case("c0 == 4", lambda m, x, c: m.add(c[0] == 4), timeout=20)
