import math
from fractions import Fraction as F
from itertools import product
from ortools.linear_solver import pywraplp

def solve_farkas(h0, b0, b1, b2):
    defects = [h0 * ((-1) ** j) for j in range(5)]
    sheets = [b0, b1, b2]
    offsets = [0, 0, 0]
    for h in defects:
        sheets.append((3*sheets[-1] - 3*sheets[-2] + sheets[-3] - h) % 4)
        offsets.append(3*offsets[-1] - 3*offsets[-2] + offsets[-3] + 12*h)
    U = [4 if b == 0 else 3 for b in sheets]

    mip = pywraplp.Solver.CreateSolver("CBC")
    ui = [mip.IntVar(0, 1000, f"u{j}") for j in range(8)]
    vi = [mip.IntVar(0, 1000, f"v{j}") for j in range(8)]
    for fn in [lambda j: 1, lambda j: j, lambda j: j*(j-1)//2]:
        mip.Add(sum(fn(j)*(vi[j] - ui[j]) for j in range(8)) == 0)
    mip.Add(sum(vi[j] for j in range(8)) >= 1)
    mip.Add(sum(ui[j]*offsets[j] + vi[j]*(U[j]-offsets[j]) for j in range(8)) <= 0)
    mip.Minimize(sum(ui[j] + vi[j] for j in range(8)))
    st = mip.Solve()
    assert st == pywraplp.Solver.OPTIMAL, (h0, b0, b1, b2, st)
    uv = [int(round(ui[j].solution_value())) for j in range(8)]
    vv = [int(round(vi[j].solution_value())) for j in range(8)]
    assert all(x >= 0 for x in uv + vv)
    for fn in [lambda j: 1, lambda j: j, lambda j: j*(j-1)//2]:
        assert sum(fn(j)*(vv[j] - uv[j]) for j in range(8)) == 0
    assert sum(vv) >= 1
    slack = sum(uv[j]*offsets[j] + vv[j]*(U[j]-offsets[j]) for j in range(8))
    assert slack <= 0, (h0, b0, b1, b2, slack, uv, vv)
    return uv, vv, slack

certs = []
max_coeff = 0
for h0 in (-1, 1):
    for b0, b1, b2 in product(range(4), repeat=3):
        uv, vv, slack = solve_farkas(h0, b0, b1, b2)
        max_coeff = max(max_coeff, max(uv), max(vv))
        certs.append((h0, b0, b1, b2, uv, vv, slack))

print(f"Synthesized & exact-checked {len(certs)} integer Farkas certificates! max_coeff={max_coeff}")

def in_S(x, p):
    rem4 = (4 * x) % p
    sheet = (4 * x) // p
    return (3 * rem4 < p) and (sheet == 0 or 4 * rem4 < p)

def z4(x, p):
    return F((4 * x) % p, p)

for p in range(49, 105):
    pts = [x for x in range(p) if in_S(x, p)]
    pts_set = set(pts)
    for a in pts:
        for b in range(p):
            for c in range(p):
                seq = [(a + b*j + c*(j*(j-1)//2)) % p for j in range(8)]
                if all(v in pts_set for v in seq):
                    zs = [z4(v, p) for v in seq]
                    d3 = [zs[j+3]-3*zs[j+2]+3*zs[j+1]-zs[j] for j in range(5)]
                    assert all(d == 0 for d in d3), (p, seq, zs, d3)
print("Finite Z/pZ quadratic k=8 check passed for all integers p in [49, 104]!")

for L in range(3, 9):
    ok = True
    for p in range(49, 85):
        pts = [x for x in range(p) if in_S(x, p)]
        pts_set = set(pts)
        for a in pts:
            for d in range(1, p):
                seq = [(a + j*d) % p for j in range(L)]
                if all(v in pts_set for v in seq):
                    zs = [z4(v, p) for v in seq]
                    d2 = [zs[j+2]-2*zs[j+1]+zs[j] for j in range(L-2)]
                    if any(v != 0 for v in d2):
                        ok = False
                        break
            if not ok: break
        if not ok: break
    print(f"Affine lift length {L} on p in [49,84]: {ok}")

c_old = 3 * (4 * math.log(14/9) * math.log(72/19)) ** (1/3)
c_new = 3 * (4 * math.log(14/9) * math.log(48/13)) ** (1/3)
print(f"C_8 old (19/72): {c_old:.6f}, C_8 new (13/48): {c_new:.6f}")

import json
with open(".oma/142/sol-asymptotic-lower/farkas_13_48.json", "w") as f:
    json.dump(certs, f)
