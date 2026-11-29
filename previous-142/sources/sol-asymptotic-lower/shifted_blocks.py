"""Exact seven-term audit and shifted quadratic block searches."""

from argparse import ArgumentParser
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import gcd, lcm, log, prod, sqrt
from pathlib import Path

from verify_candidates import half_open_polytope, successive_differences


def alternating_sheets(k, q, h, first):
    sheets = list(first)
    while len(sheets) < k:
        j = len(sheets) - 3
        sheets.append((3 * sheets[-1] - 3 * sheets[-2] + sheets[-3] - h * (-1)**j) % q)
    return sheets


def high_positions(k, h):
    # The third difference of this indicator is 4*h*(-1)^j.
    return tuple((j % 2 == 1) == (h == 1) for j in range(k))


def circuits(k, degree):
    """Minimal integer relations among evaluations of a degree-d polynomial."""
    for indices in combinations(range(k), degree + 2):
        denominators = [prod(i - j for j in indices if i != j) for i in indices]
        scale = lcm(*denominators)
        weights = [scale // value for value in denominators]
        assert gcd(*weights) == 1
        for sign in (-1, 1):
            yield tuple((i, sign * w) for i, w in zip(indices, weights))


def certificate(lower, upper, sheets, highs, unit, degree):
    for relation in circuits(len(sheets), degree):
        slack = sum(w * ((lower if w > 0 else upper)[sheets[i]] - unit * highs[i])
                    for i, w in relation)
        if slack >= 0:
            return relation, slack
    return None


def exact_audit(lower, upper):
    # Both seven-term candidates are expressed in units of 1/144.
    unit = 36
    outcomes = Counter()
    certs = []
    witness = None
    for h, first in product((-1, 1), product(range(4), repeat=3)):
        sheets = alternating_sheets(7, 4, h, first)
        highs = high_positions(7, h)
        bounds = []
        for j, (sheet, high) in enumerate(zip(sheets, highs)):
            w = (1, j, j * (j - 1) // 2)
            bounds += [(tuple(-v for v in w), unit * high - lower[sheet], False),
                       (w, upper[sheet] - unit * high, True)]
        vertices = half_open_polytope(3, bounds)
        outcomes[h, bool(vertices)] += 1
        if h == 1:
            assert not vertices, (first, sheets)
            cert = certificate(lower, upper, sheets, highs, unit, 2)
            assert cert is not None
            relation, slack = cert
            certs.append((first, relation, slack))
        elif vertices and witness is None:
            a, b, c = (sum(values, F(0)) / len(vertices) for values in zip(*vertices))
            z = [(a + j*b + j*(j-1)//2*c + unit*high)/144 for j, high in enumerate(highs)]
            witness = tuple((sheet + val)/4 for sheet, val in zip(sheets, z))
    assert witness is not None
    assert all(x.denominator == 1 for x in successive_differences(witness, 3))
    assert successive_differences(tuple((4*x) % 1 for x in witness), 3) == (-1, 1, -1, 1)
    print("exact seven-term polytope cases", dict(sorted(outcomes.items())), flush=True)
    print("nonlifting rational quadratic witness", [str(x) for x in witness], flush=True)
    print("integer Farkas certificates for h=+1:", len(certs), flush=True)
    print("seven-term block density:", sum(F(u-l, 144*4) for l, u in zip(lower, upper)))
    return certs


def modular_checks(first=49, last=104):
    for p in range(first, last + 1):
        good7 = {x for x in range(p) if 3*p <= 144*((4*x) % p) < [48,36,38,36][4*x//p]*p}
        best7 = {x for x in range(p) if 144*((4*x) % p) < [48,32,35,32][4*x//p]*p}
        good8 = {x for x in range(p) if (3 if 4*x//p == 0 else 4)*((4*x) % p) < p}
        aff = {x for x in range(p) if 7*p <= 30*x < 15*p or 19*p <= 30*x < 29*p}
        for a, d in product(aff, range(p)):
            x = [(a + j*d) % p for j in range(5)]
            if all(t in aff for t in x):
                z = [(30*t) % (15*p) for t in x]
                gap = z[0]**2 + z[4]**2 - 2*z[2]**2
                assert gap >= 31*p*p or not any(successive_differences(z, 2))
        for a, d in product(good7 | best7 | good8, range(p)):
            pts = [(a + j*d) % p for j in range(3)]
            if any(all(t in block for t in pts) for block in (good7, best7, good8)):
                assert not any(successive_differences([(4*t) % p for t in pts], 2))
        for a, b, c in product(good7 | best7 | good8, range(p), range(p)):
            pts = [(a + j*b + j*(j-1)//2*c) % p for j in range(8)]
            if any(all(t in block for t in pts[:7]) for block in (good7, best7)):
                z = [(4*t) % p for t in pts[:7]]
                defects = successive_differences(z, 3)
                if any(defects):
                    assert defects == (-p, p, -p, p)
                    gap = successive_differences([t*t for t in z], 4)[0]
                    assert 2*gap >= p*p
            if all(t in good8 for t in pts):
                assert not any(successive_differences([(4*t) % p for t in pts], 3))
    print(f"verified affine 5, both quadratic 7 potentials, and quadratic 8 lifting for all moduli {first}..{last}")


def search(k, q, degree, unit, phases, target, margin, seconds, anchored):
    from ortools.sat.python import cp_model

    model = cp_model.CpModel()
    upper_limit = 4 * unit // 3
    lower = [model.new_int_var(0, upper_limit, f"l{i}") for i in range(q)]
    upper = [model.new_int_var(0, upper_limit, f"u{i}") for i in range(q)]
    widths = [u - l for l, u in zip(lower, upper)]
    for width in widths:
        model.add(width >= 1)
        model.add(width <= widths[0])
    if anchored:
        for endpoint in lower:
            model.add(endpoint == 0)
        model.add(upper[0] == upper_limit)
    else:
        model.add_min_equality(0, lower)
    threshold = int(target * 4 * unit * q) + 1
    model.add(sum(widths) >= threshold)
    model.maximize(sum(widths))
    relations = list(circuits(k, degree))
    tests = {}
    clauses = set()
    for h, first in product(phases, product(range(q), repeat=3)):
        sheets = alternating_sheets(k, q, h, first)
        highs = high_positions(k, h)
        options = set()
        for relation in relations:
            lo = [0]*q
            hi = [0]*q
            for i, w in relation:
                (lo if w > 0 else hi)[sheets[i]] += w
            rhs = margin + unit * sum(w for i, w in relation if highs[i])
            mass = sum(lo)
            if rhs > mass * (upper_limit - 1):
                continue
            key = (tuple(lo), tuple(hi), rhs)
            if key not in tests:
                bit = model.new_bool_var(f"separate_{len(tests)}")
                tests[key] = bit
                model.add(sum(w*l+v*u for w, l, v, u in zip(lo, lower, hi, upper)) >= rhs).only_enforce_if(bit)
            options.add(tests[key].index)
        clauses.add(tuple(sorted(options)))
    bits = {bit.index: bit for bit in tests.values()}
    for clause in sorted(clauses):
        model.add_bool_or(bits[i] for i in clause)
    solver = cp_model.CpSolver()
    solver.parameters.num_workers = 1
    solver.parameters.random_seed = 142
    solver.parameters.max_time_in_seconds = seconds
    status = solver.solve(model)
    print(f"k={k} Q={q} degree={degree} unit={unit} phases={phases} target={target} "
          f"margin={margin} comparisons={len(tests)} clauses={len(clauses)} {solver.status_name(status)}", flush=True)
    if status in (cp_model.FEASIBLE, cp_model.OPTIMAL):
        lo = [solver.value(x) for x in lower]
        hi = [solver.value(x) for x in upper]
        density = F(sum(u-l for u,l in zip(hi,lo)), 4*unit*q)
        print(f"  lower={lo} upper={hi} density={density} bound={solver.best_objective_bound}", flush=True)


def constants():
    a5 = F(3, 5)
    b7 = F(49, 192)
    b8 = F(13, 48)
    a8 = F(9, 14)
    print(f"seven-term original C7 = 3 (4 log(14/9) log(288/73))^(1/3) = {3*(4*log(F(14,9))*log(F(288,73)))**(1/3):.12f}")
    print(f"one-stage sqrt-log coefficient for k=5,6 = 2 sqrt(2 log(5/3)) = {2*sqrt(2*log(1/a5)):.12f}")
    for k, a, b in [(5, a5, F(1, 4)), (6, a5, F(1, 4)), (7, a8, b7), (8, a8, b8)]:
        qualifier = " with the original pure lift" if k == 8 else ""
        print(f"two-stage C{k}{qualifier} = 3 (4 log({1/a}) log({1/b}))^(1/3)"
              f" = {3*(4*log(1/a)*log(1/b))**(1/3):.12f}")


def main():
    parser = ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    audit = sub.add_parser("audit")
    audit.add_argument("--modular", action="store_true")
    audit.add_argument("--lean-table", type=Path)
    find = sub.add_parser("search")
    find.add_argument("--length", type=int, nargs="+", required=True)
    find.add_argument("--sheets", type=int, nargs="+", required=True)
    find.add_argument("--degree", type=int, required=True)
    find.add_argument("--unit", type=int, default=36)
    find.add_argument("--phases", type=int, nargs="+", default=[-1, 1])
    find.add_argument("--target", type=F, default=F(13,48))
    find.add_argument("--margin", type=int, default=0)
    find.add_argument("--anchored", action="store_true")
    find.add_argument("--seconds", type=int, default=8)
    args = parser.parse_args()
    if args.command == "audit":
        exact_audit([3] * 4, [48, 36, 38, 36])
        certs = exact_audit([0] * 4, [48, 32, 35, 32])
        if args.lean_table:
            entries = []
            for first, relation, slack in certs:
                weights = [dict(relation).get(i, 0) for i in range(7)]
                idx = first[0]*16 + first[1]*4 + first[2]
                entries.append(f"  | {idx} => vec7 " + " ".join(f"({w})" for w in weights))
            args.lean_table.write_text("\n".join(entries) + "\n", encoding="utf-8")
        constants()
        if args.modular:
            modular_checks()
    else:
        for k, q in product(args.length, args.sheets):
            search(k, q, args.degree, args.unit, tuple(args.phases), args.target, args.margin, args.seconds, args.anchored)


if __name__ == "__main__":
    main()

