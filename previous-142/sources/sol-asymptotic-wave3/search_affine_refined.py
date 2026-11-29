"""Search rational torus blocks by enumerating grid patterns and solving CP-SAT."""

from argparse import ArgumentParser
from fractions import Fraction as F
from itertools import combinations, product
from math import lcm, prod
from time import monotonic

from ortools.sat.python import cp_model


def affine_carries(k):
    """Carry tuples of u+jv on the unit square; lower faces have interior neighbors."""
    breaks = sorted({F(i, j) for j in range(1, k) for i in range(j + 1)})
    patterns = set()
    for v0, v1 in zip(breaks, breaks[1:]):
        v = (v0 + v1) / 2
        vertical = sorted({F(0), F(1)} | {(-j * v) % 1 for j in range(1, k)})
        for u0, u1 in zip(vertical, vertical[1:]):
            u = (u0 + u1) / 2
            patterns.add(tuple(int(u + j * v) for j in range(k)))
    return sorted(patterns)


def clip(polygon, a, b, c):
    """Intersect a closed polygon with a*u+b*v<=c, in exact arithmetic."""
    if not polygon:
        return []
    result = []
    x0, y0 = polygon[-1]
    f0 = a * x0 + b * y0 - c
    for x1, y1 in polygon:
        f1 = a * x1 + b * y1 - c
        if (f1 < 0 < f0) or (f0 < 0 < f1):
            t = f0 / (f0 - f1)
            result.append((x0 + t * (x1 - x0), y0 + t * (y1 - y0)))
        if f1 <= 0:
            result.append((x1, y1))
        x0, y0, f0 = x1, y1, f1
    return result


def carry_polygon(carries):
    polygon = [(F(0), F(0)), (F(1), F(0)), (F(1), F(1)), (F(0), F(1))]
    for j, n in enumerate(carries):
        polygon = clip(polygon, 1, j, n + 1)
        polygon = clip(polygon, -1, -j, -n)
    return polygon


def quadratic_minimum(polygon, a, b, c, d):
    """Minimize a*u+b*v^2+c*v+d on the given polygon."""
    def value(u, v):
        return a * u + (b * v + c) * v + d

    smallest = min(value(u, v) for u, v in polygon)
    u0, v0 = polygon[-1]
    for u1, v1 in polygon:
        du, dv = u1 - u0, v1 - v0
        if b > 0 and dv:
            t = -(a * du + (2 * b * v0 + c) * dv) / (2 * b * dv * dv)
            if 0 < t < 1:
                smallest = min(smallest, value(u0 + t * du, v0 + t * dv))
        u0, v0 = u1, v1
    return smallest


def dot(weights, seq):
    return sum(w * x for w, x in zip(weights, seq))


def differences(seq, order):
    seq = tuple(seq)
    for _ in range(order):
        seq = tuple(y - x for x, y in zip(seq, seq[1:]))
    return seq


def affine_patterns(k, m, q, reversal_invariant):
    """Yield AP patterns, identifying reversals when the test is symmetric."""
    for carries in affine_carries(k):
        polygon = carry_polygon(carries)
        for a, d in product(range(m), repeat=2):
            cells = tuple((a + j * d + n) % m for j, n in enumerate(carries))
            if reversal_invariant and cells > cells[::-1]:
                continue
            # Representatives for x_j and {Q x_j}, each plus (u+j*v)/m.
            raw = tuple(i - n for i, n in zip(cells, carries))
            residues = tuple((q * i) % m - q * n for i, n in zip(cells, carries))
            yield cells, raw, residues, polygon


def affine_search(k, m, q, seconds, runs, weights, a, c, gamma):
    model = cp_model.CpModel()
    take = [model.new_bool_var(f"take_{i}") for i in range(m)]
    if runs:
        starts = [model.new_bool_var(f"start_{i}") for i in range(m)]
        for i in range(m):
            model.add(starts[i] >= take[i] - take[i - 1])
        model.add(sum(starts) <= runs)
    if weights is None:
        # Restrict the pure lifting search to blocks containing the zero cell.
        model.add(take[0] == 1)
    forbidden = set()
    if weights is not None:
        weights = tuple(weights[:k]) + (0,) * max(0, k - len(weights))
    reversal_invariant = weights is None or weights == weights[::-1]
    for cells, raw, zs, polygon in affine_patterns(k, m, q, reversal_invariant):
        zs_lift = not any(differences(zs, 2))
        if weights is None:
            bad = not zs_lift
        else:
            w_z = dot(weights, zs)
            w_x = dot(weights, raw)
            if zs_lift:
                bad = a * w_x < 0
            else:
                # Denominator m^2.  The common term u+j*v has q as its scale.
                bound = quadratic_minimum(
                    polygon, 2 * q * w_z,
                    q * q * dot(weights, [j*j for j in range(k)]),
                    2 * q * dot(weights, [j*z for j, z in enumerate(zs)]),
                    dot(weights, [z*z for z in zs]),
                )
                bad = bound + m * (a*w_x + c*w_z) < gamma*m*m
        if bad:
            forbidden.add(tuple(sorted(set(cells))))
    for edge in sorted(forbidden):
        model.add_bool_or(take[i].Not() for i in edge)
    threshold = (5*m)//9 + 1 if k == 4 else ((3*m)//5+1 if k <= 6 else (9*m)//14+1)
    model.add(sum(take) >= threshold)
    model.maximize(sum(take))
    solver = solver_for(seconds)
    status = solver.solve(model)
    print(f"affine k={k} m={m} Q={q} runs={runs} a={a} c={c} W={weights} "
          f"edges={len(forbidden)} {solver.status_name(status)}", flush=True)
    if status in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        result = [i for i, bit in enumerate(take) if solver.value(bit)]
        print(f"  size={len(result)}/{m} gap={gamma} cells={result} "
              f"objective_bound={solver.best_objective_bound}", flush=True)


def alternating_windows(k, phase):
    """Signed divided differences on four alternating indices."""
    windows = []
    for indices in combinations(range(k), 4):
        if not all((v-u) % 2 for u, v in zip(indices, indices[1:])):
            continue
        denoms = [abs(prod(i-j for j in indices if i != j)) for i in indices]
        multiplier = lcm(*denoms)
        weights = [multiplier // divisor for divisor in denoms]
        windows.append((
            tuple((i, w) for i, w in zip(indices, weights) if (i+phase) % 2 == 0),
            tuple((i, w) for i, w in zip(indices, weights) if (i+phase) % 2 == 1),
        ))
    return windows


def quadratic_search(k, q, scale, seconds, phases, alpha_max, normalize, mask):
    model = cp_model.CpModel()
    alpha = [model.new_int_var(0, alpha_max*scale, f"alpha_{i}") for i in range(q)]
    beta = [model.new_int_var(0, scale, f"beta_{i}") for i in range(q)]
    if normalize:
        model.add(beta[0] == scale)
    if mask is not None:
        for i, value in enumerate(beta):
            model.add(value == (scale if mask & (1 << i) else 0))
    model.add(sum(beta)-sum(alpha) >= 1)
    model.maximize(sum(beta)-sum(alpha))
    conditions = {}
    disjunctions = set()
    for phase in phases:
        windows = alternating_windows(k, phase)
        for first in product(range(q), repeat=3):
            sheets = list(first)
            while len(sheets) < k:
                i = len(sheets)-3
                sheets.append((3*sheets[-1]-3*sheets[-2]+sheets[-3]
                               + (-1 if (i+phase) % 2 == 0 else 1)) % q)
            disj = set()
            for lows, highs in windows:
                lo = [0]*q
                hi = [0]*q
                for i, weight in lows:
                    lo[sheets[i]] += weight
                for i, weight in highs:
                    hi[sheets[i]] += weight
                key = (tuple(lo), tuple(hi))
                if key not in conditions:
                    bit = model.new_bool_var(f"separate_{len(conditions)}")
                    conditions[key] = len(conditions), bit
                    model.add(dot(lo, alpha) >= dot(hi, beta)).only_enforce_if(bit)
                disj.add(conditions[key][0])
            disjunctions.add(tuple(sorted(disj)))
    bits = [bit for _, bit in conditions.values()]
    for clause in sorted(disjunctions):
        model.add_bool_or(bits[i] for i in clause)
    solver = solver_for(seconds)
    status = solver.solve(model)
    print(f"quadratic k={k} Q={q} scale={scale} phases={phases} alpha_max={alpha_max} disjunctions={len(disjunctions)} "
          f"comparisons={len(conditions)} {solver.status_name(status)}", flush=True)
    if status in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        print("  alpha", [solver.value(x) for x in alpha], "beta",
              [solver.value(x) for x in beta], "gain", solver.objective_value,
              "bound", solver.best_objective_bound, flush=True)


def solver_for(seconds):
    solver = cp_model.CpSolver()
    solver.parameters.num_workers = 1
    solver.parameters.max_time_in_seconds = seconds
    solver.parameters.random_seed = 142
    return solver


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=["affine", "quadratic"])
    parser.add_argument("--length", type=int, nargs="+", required=True)
    parser.add_argument("--dilation", type=int, nargs="+", required=True)
    parser.add_argument("--grid", type=int, nargs="+", default=[36])
    parser.add_argument("--runs", type=int, default=0)
    parser.add_argument("--seconds", type=int, default=10)
    parser.add_argument("--weights", type=int, nargs="+")
    parser.add_argument("--a", type=F, default=F(0))
    parser.add_argument("--c", type=F, default=F(0))
    parser.add_argument("--gamma", type=F, default=F(1, 10000))
    parser.add_argument("--scale", type=int, default=1)
    parser.add_argument("--phases", type=int, nargs="+", default=[0, 1])
    parser.add_argument("--alpha-max", type=int, default=1)
    parser.add_argument("--normalize", action="store_true")
    parser.add_argument("--mask", type=lambda x: int(x, 0))
    args = parser.parse_args()
    start = monotonic()
    if args.stage == "affine":
        for k, q, m in product(args.length, args.dilation, args.grid):
            if m % q == 0:
                affine_search(k, m, q, args.seconds, args.runs,
                              args.weights, args.a, args.c, args.gamma)
    else:
        for k, q in product(args.length, args.dilation):
            quadratic_search(k, q, args.scale, args.seconds, tuple(args.phases), args.alpha_max, args.normalize, args.mask)
    print(f"elapsed {monotonic()-start:.2f}s", flush=True)


if __name__ == "__main__":
    main()

