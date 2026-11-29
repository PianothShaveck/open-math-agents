from audit_cubic import circuits
from itertools import product
from fractions import Fraction


def obstacles(q, denominator, limit):
    extremum = (16*limit-1)//denominator
    adjacent = (10*limit-1)//denominator
    relations = tuple(circuits(9, 4))
    classifications = set()
    surviving = 0
    for defects in product(range(-extremum, extremum+1), repeat=4):
        if not any(defects) or any(abs(a+b) > adjacent for a, b in zip(defects, defects[1:])):
            continue
        offset = [0]*5
        for j, defect in enumerate(defects):
            offset.append(denominator*defect+5*offset[j+4]-10*offset[j+3]+10*offset[j+2]-5*offset[j+1]+offset[j])
        restrictions = [(row, sum(w*offset[i] for i, w in row)) for row in relations]
        if any(limit*sum(w for _, w in row if w < 0) >= rhs for row, rhs in restrictions):
            continue
        surviving += 1
        for start in product(range(q), repeat=5):
            sheets = list(start)
            for j, defect in enumerate(defects):
                y = 5*sheets[j+4]-10*sheets[j+3]+10*sheets[j+2]-5*sheets[j+1]+sheets[j]
                sheets.append((y-defect) % q)
            clauses = {}
            for row, rhs in restrictions:
                if rhs > 0:
                    continue
                upper = [0]*q
                for i, w in row:
                    if w < 0:
                        upper[sheets[i]] += w
                weights = tuple(upper)
                clauses[weights] = max(clauses.get(weights, rhs), rhs)
            classifications.add(tuple(sorted(clauses.items())))
    return surviving, tuple(sorted(classifications))


def search(q, denominator, limit):
    from ortools.sat.python import cp_model

    surviving, terms = obstacles(q, denominator, limit)
    model = cp_model.CpModel()
    caps = [model.new_int_var(0, limit, f"cap_{i}") for i in range(q)]
    model.add(caps[0] >= 1)
    for cap in caps[1:]:
        model.add(caps[0] >= cap)
    model.maximize(sum(caps))
    tests = {}
    for row in terms:
        bits = []
        for weights, rhs in row:
            if (weights, rhs) not in tests:
                bit = model.new_bool_var(f"test_{len(tests)}")
                model.add(sum(w*c for w, c in zip(weights, caps)) >= rhs).only_enforce_if(bit)
                tests[(weights, rhs)] = bit
            bits.append(tests[(weights, rhs)])
        model.add_bool_or(bits)
    solver = cp_model.CpSolver()
    solver.parameters.num_workers = 1
    solver.parameters.max_time_in_seconds = 3
    status = solver.solve(model)
    answer = solver.status_name(status)
    if status in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        widths = [solver.value(c) for c in caps]
        if all(any(sum(w*c for w, c in zip(weights, widths)) >= rhs
                   for weights, rhs in row) for row in terms):
            answer += f" caps={widths} density={Fraction(sum(widths), q*denominator)}"
    print(f"anchored quartic screening Q={q} denominator={denominator} cap<={limit} "
          f"{surviving} surviving global defects {len(terms)} distinct clauses: {answer}",
          flush=True)


if __name__ == "__main__":
    for q, limit in [(2, 8), (3, 8), (4, 8), (2, 11)]:
        search(q, 48, limit)
