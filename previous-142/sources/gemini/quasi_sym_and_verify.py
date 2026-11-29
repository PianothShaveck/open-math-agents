from pathlib import Path
import time
from ortools.sat.python import cp_model

base = Path('/home/miste/lefttosolve/open-math-agents/.oma/142')
bounds = dict(tuple(map(int, l.split())) for l in (base / 'b003004.txt').read_text().splitlines() if l and l[0].isdigit())
tight_L = [L for L in range(6, 116) if bounds[L] != bounds[L-1]+1 and bounds.get(L+1) != bounds[L]]

# Independent verification of f24_16_ends via CP-SAT enumeration!
def count_cp(M, target, force_ends=False):
    m = cp_model.CpModel()
    x = [m.new_bool_var(f'x{i}') for i in range(M)]
    if force_ends:
        m.add(x[0] == 1); m.add(x[M-1] == 1)
    for d in range(1, (M - 1)//4 + 1):
        for a in range(0, M - 4*d):
            m.add_bool_or([~x[a + j*d] for j in range(5)])
    m.add(sum(x) == target)
    cnt = [0]
    class CB(cp_model.CpSolverSolutionCallback):
        def on_solution_callback(self): cnt[0] += 1
    s = cp_model.CpSolver()
    s.parameters.enumerate_all_solutions = True
    s.solve(m, CB())
    return cnt[0]

print("Independent CP-SAT counts:",
      "f24_17=", count_cp(24, 17, False),
      "f24_16_ends=", count_cp(24, 16, True),
      "f23_16=", count_cp(23, 16, False),
      "f23_15=", count_cp(23, 15, False), flush=True)

# Quasi-palindromic exact bounds for N=117, |S|=69: sum_{i=1..58} (x_i != x_{118-i}) <= K
N = 117
for K in [0, 2, 4, 6, 8, 10]:
    t0 = time.time()
    m = cp_model.CpModel()
    x = [None] + [m.new_bool_var(f'x{i}') for i in range(1, N + 1)]
    for i in [1, 2, 116, 117]: m.add(x[i] == 1)
    m.add(sum(x[1:]) == 69)
    # Also add our proven mod-5 lower bounds!
    for r, lb in [(0,5), (1,6), (2,6), (3,5), (4,5)]:
        m.add(sum(x[i] for i in range(1, N + 1) if i % 5 == r) >= lb)
    diffs = []
    for i in range(3, 59):
        dvar = m.new_bool_var(f'd{i}')
        m.add(dvar >= x[i] - x[118 - i])
        m.add(dvar >= x[118 - i] - x[i])
        diffs.append(dvar)
    m.add(sum(diffs) <= K)
    for d in range(1, (N - 1)//4 + 1):
        for a in range(1, N - 4*d + 1):
            m.add_bool_or([~x[a + j*d] for j in range(5)])
    for L in tight_L:
        b = bounds[L]
        for d in range(1, (N - 1)//(L - 1) + 1):
            for a in range(1, N - (L - 1)*d + 1):
                m.add(sum(x[a + j*d] for j in range(L)) <= b)
    s = cp_model.CpSolver()
    s.parameters.num_search_workers = 8
    s.parameters.max_time_in_seconds = 15
    st = s.solve(m)
    print(f"Quasi-palindromic asym <= {K} pairs: {s.status_name(st)} ({time.time()-t0:.2f}s)", flush=True)
    if st == cp_model.UNKNOWN:
        break
