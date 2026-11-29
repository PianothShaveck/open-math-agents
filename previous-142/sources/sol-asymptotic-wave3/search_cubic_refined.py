"""Search anchored cubic caps of width at most 1/6 with exact circuit exclusions."""

from fractions import Fraction
from itertools import product
from math import comb

from ortools.sat.python import cp_model
from shifted_blocks import circuits


def search(length, sheets, denominator):
    model = cp_model.CpModel()
    cap = denominator // 6
    offset = denominator // 16
    widths = [model.new_int_var(1, cap, f"cap_{s}") for s in range(sheets)]
    model.add(widths[0] == cap)
    target = int(Fraction(7, 48) * sheets * denominator)
    model.add(sum(widths) >= target + 1)
    model.maximize(sum(widths))
    relations = list(circuits(length, 3))
    tests = {}
    clauses = set()
    for phase, initial in product((-1, 1), product(range(sheets), repeat=4)):
        path = list(initial)
        while len(path) < length:
            j = len(path) - 4
            next_sheet = -phase * (-1)**j
            next_sheet -= sum((-1)**i * comb(4, i) * path[j+i] for i in range(4))
            path.append(next_sheet % sheets)
        options = set()
        for relation in relations:
            rhs = offset * sum(w for i, w in relation if phase * (-1)**i == 1)
            if rhs >= 0:
                continue
            weights = tuple(sum(w for i, w in relation if path[i] == s and w < 0)
                            for s in range(sheets))
            key = weights, rhs
            if key not in tests:
                bit = model.new_bool_var(f"cut_{len(tests)}")
                tests[key] = bit
                model.add(sum(w*x for w, x in zip(weights, widths)) >= rhs).only_enforce_if(bit)
            options.add(tests[key].index)
        clauses.add(tuple(sorted(options)))
    bits = {bit.index: bit for bit in tests.values()}
    for clause in clauses:
        model.add_bool_or(bits[i] for i in clause)
    solver = cp_model.CpSolver()
    solver.parameters.num_workers = 1
    solver.parameters.max_time_in_seconds = 6
    status = solver.solve(model)
    print(f"cubic k={length} Q={sheets} denominator={denominator} "
          f"clauses={len(clauses)} {solver.status_name(status)}", flush=True)
    if status in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        values = [solver.value(x) for x in widths]
        print(f"  caps={values} density={Fraction(sum(values), denominator*sheets)}", flush=True)


if __name__ == "__main__":
    for length, sheets in [(9, 2), (9, 3), (9, 4), (10, 2), (12, 2), (16, 2)]:
        search(length, sheets, 96)
