#!/usr/bin/env python3
"""Exact half-open cubic lifting audits for finite families of sheet intervals."""

from fractions import Fraction
from itertools import combinations, product
from math import gcd, lcm, prod
from pathlib import Path


def circuits(length, degree):
    for indices in combinations(range(length), degree + 2):
        denominators = [prod(i-j for j in indices if i != j) for i in indices]
        modulus = lcm(*denominators)
        weights = [modulus // d for d in denominators]
        assert gcd(*weights) == 1
        for sign in (1, -1):
            yield tuple(zip(indices, (sign*w for w in weights)))


def paths(q, defects):
    for start in product(range(q), repeat=4):
        sheets = list(start)
        for j, defect in enumerate(defects):
            recurrence = 4*sheets[j+3]-6*sheets[j+2]+4*sheets[j+1]-sheets[j]
            sheets.append((recurrence-defect) % q)
        yield tuple(sheets)


def certificates(q, denominator, limit):
    """Enumerate all possible defect vectors and their sheet recurrences."""
    extremum = (8*limit-1) // denominator
    adjacent = (6*limit-1) // denominator
    rows = tuple(circuits(9, 3))
    total = 0
    universal = 0
    tests = set()
    for defects in product(range(-extremum, extremum+1), repeat=5):
        if not any(defects) or any(abs(a+b) > adjacent for a, b in zip(defects, defects[1:])):
            continue
        offset = [0]*4
        for j, defect in enumerate(defects):
            offset.append(denominator*defect+4*offset[j+3]-6*offset[j+2]+4*offset[j+1]-offset[j])
        restrictions = [(row, sum(w*offset[i] for i, w in row)) for row in rows]
        if any(-limit*sum(-w for _, w in row if w < 0) >= rhs for row, rhs in restrictions):
            count = q**4
            total += count
            universal += count
            continue
        for sheets in paths(q, defects):
            total += 1
            clauses = set()
            for row, rhs in restrictions:
                lower, upper = [0]*q, [0]*q
                for i, w in row:
                    (lower if w > 0 else upper)[sheets[i]] += w
                if rhs <= sum(lower)*limit:
                    clauses.add((tuple(lower), tuple(upper), rhs))
            tests.add(tuple(sorted(clauses)))
    return tuple(sorted(tests)), total, universal


def find_certificate(tests, lows, highs):
    return all(any(sum(w*x for w, x in zip(lo, lows)) + sum(w*x for w, x in zip(hi, highs)) >= rhs
                   for lo, hi, rhs in clause) for clause in tests)


def modular_audit(q, denominator, lows, highs):
    checked = 0
    rows = []
    for modulus in range(17, 58):
        subtotal = 0
        allowed = {i: (q*i) % modulus for i in range(modulus)
                   if lows[q*i//modulus]*modulus <= denominator*((q*i) % modulus)
                   < highs[q*i//modulus]*modulus}
        for a, b, c, d in product(allowed, allowed, allowed, allowed):
            terms = [a, b, c, d]
            for j in range(5):
                next_term = (4*terms[j+3]-6*terms[j+2]+4*terms[j+1]-terms[j]) % modulus
                if next_term not in allowed:
                    break
                terms.append(next_term)
            if len(terms) == 9:
                checked += 1
                subtotal += 1
                z = [allowed[i] for i in terms]
                assert all(z[j+4]-4*z[j+3]+6*z[j+2]-4*z[j+1]+z[j] == 0
                           for j in range(5)), (modulus, terms, z)
        rows.append(f"modulus={modulus} allowed={len(allowed)} admissible={subtotal}")
    label = Fraction(sum(high-low for low, high in zip(lows, highs)), q*denominator)
    path = Path(f"cubic-moduli-{label.numerator}_{label.denominator}.log")
    path.write_text(f"Q={q} denominator={denominator} lows={lows} highs={highs} density={label}\n"
                    + "\n".join(rows) + f"\ntotal admissible={checked}\n", encoding="utf-8")
    print(f"modular audit all 41 moduli 17..57, {checked} admissible nine-term sequences")


def main():
    q, d = 2, 96
    baseline = Fraction(7, 48)
    full_audit, paths_covered, unconditional = certificates(q, d, d//6)
    assert find_certificate(full_audit, (0, 0), (16, 12))
    print(f"baseline 7/48, Q=2, {paths_covered} exact rational Farkas exclusions, "
          f"{unconditional} via global width", flush=True)
    for limit in [16, 18, 20, 22, 24]:
        tests, paths_covered, unconditional = certificates(q, d, limit)
        candidates = [(a, b) for a in range(1, limit+1) for b in range(1, a+1)
                      if Fraction(a+b, q*d) > baseline]
        successes = [(a, b) for a, b in candidates if find_certificate(tests, (0, 0), (a, b))]
        print(f"anchored Q={q} denominator={d} max endpoint={limit}: {len(candidates)} candidates, "
              f"{paths_covered} nonzero defect paths per candidate, "
              f"{unconditional} globally excluded, certified improvements={successes}", flush=True)
    for q, d in [(2, 48), (2, 96)]:
        limit = d//6
        tests, paths_covered, unconditional = certificates(q, d, limit)
        candidates = [(a, b, c, e) for a in range(limit) for b in range(a+1, limit+1)
                      for c in range(limit) for e in range(c+1, limit+1)
                      if min(a, c) == 0 and Fraction(b-a+e-c, q*d) > baseline]
        successes = [row for row in candidates if find_certificate(tests, row[::2], row[1::2])]
        print(f"shifted Q={q} denominator={d} max endpoint={limit}: {len(candidates)} candidates, "
              f"{paths_covered} nonzero defect paths per candidate, "
              f"{unconditional} globally excluded, certified improvements={successes}", flush=True)
    for d in (72, 144, 288, 384):
        limit = d//4
        tests, paths_covered, unconditional = certificates(2, d, limit)
        best = baseline
        choices = []
        tested = 0
        for a in range(1, limit+1):
            for b in range(1, a+1):
                density = Fraction(a+b, 2*d)
                if density <= baseline:
                    continue
                tested += 1
                if density >= best and find_certificate(tests, (0, 0), (a, b)):
                    if density > best:
                        best, choices = density, []
                    choices.append((a, b))
        print(f"anchored Q=2 denominator={d}, max endpoint={limit}: tested={tested}, "
              f"paths={paths_covered}, global exclusions={unconditional}, "
              f"strongest certified density={best}, caps={choices}", flush=True)
    strongest, paths_covered, unconditional = certificates(2, 72, 16)
    assert find_certificate(strongest, (0, 0), (16, 9))
    print(f"Selected cubic lift Q=2, density=25/144, residue caps=(2/9,1/8), "
          f"{paths_covered} nonzero defect paths, {unconditional} width exclusions.")
    modular_audit(2, 72, (0, 0), (16, 9))
    print("Baseline cubic lift Q=2, density=7/48, residue caps=(1/6,1/8).")
    modular_audit(2, 96, (0, 0), (16, 12))


if __name__ == "__main__":
    main()
