from pathlib import Path
import time
from ortools.linear_solver import pywraplp

base = Path('/home/miste/lefttosolve/open-math-agents/.oma/142')
bounds = {}
for line in (base / 'b003004.txt').read_text().splitlines():
    if line and line[0].isdigit():
        k, v = map(int, line.split())
        bounds[k] = v

def solve_lp(N, max_L, use_ap=True, force_ends=False):
    solver = pywraplp.Solver.CreateSolver('GLOP')
    x = [None] + [solver.NumVar(0.0, 1.0, f'x{i}') for i in range(1, N + 1)]
    if force_ends:
        for i in [1, 2, N-1, N]:
            x[i].SetLb(1.0)
    for d in range(1, (N - 1)//4 + 1):
        for a in range(1, N - 4*d + 1):
            solver.Add(sum(x[a + j*d] for j in range(5)) <= 4)
    tight_L = []
    for L in range(6, max_L + 1):
        b = bounds[L]
        if b == bounds[L-1] + 1:
            continue
        if L + 1 <= max_L and bounds[L+1] == b:
            continue
        tight_L.append(L)
    for L in tight_L:
        b = bounds[L]
        max_d = (N - 1)//(L - 1) if use_ap else 1
        for d in range(1, max_d + 1):
            for a in range(1, N - (L - 1)*d + 1):
                solver.Add(sum(x[a + j*d] for j in range(L)) <= b)
    solver.Maximize(sum(x[1:]))
    st = solver.Solve()
    vals = [x[i].solution_value() for i in range(1, N + 1)]
    return solver.Objective().Value(), vals

for N, max_L, fe in [
    (117, 104, False),
    (117, 108, False),
    (117, 112, False),
    (117, 115, False),
    (117, 115, True),
    (116, 115, False),
    (115, 112, False),
    (115, 104, False),
]:
    obj, vals = solve_lp(N, max_L, use_ap=True, force_ends=fe)
    frac = sum(1 for v in vals if 1e-6 < v < 1 - 1e-6)
    print(f"N={N}, max_L={max_L}, force={fe}: LP={obj:.6f}, frac_vars={frac}")
    if N == 117 and max_L == 115 and fe:
        # Print summary of vals
        print("  x[1..20]:", [round(v, 3) for v in vals[:20]])
        print("  x[50..70]:", [round(v, 3) for v in vals[49:70]])
        print("  x[98..117]:", [round(v, 3) for v in vals[97:]])
