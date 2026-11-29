#!/usr/bin/env python3
"""Exact circuit screening of shifted half-open quartic sheet intervals."""
from itertools import combinations, product
from fractions import Fraction
from math import lcm, prod
import sys


def circuits():
    for indices in combinations(range(9), 6):
        denominators = [prod(i-j for j in indices if i != j) for i in indices]
        multiple = lcm(*denominators)
        for sign in (1, -1):
            yield tuple(zip(indices, (sign*multiple//d for d in denominators)))


def paths(q, denominator, limit):
    extrema = (16*limit-1)//denominator
    adjacent = (10*limit-1)//denominator
    rows = tuple(circuits())
    excluded = 0
    out = {}
    for defects in product(range(-extrema, extrema+1), repeat=4):
        if not any(defects) or any(abs(a+b) > adjacent for a, b in zip(defects, defects[1:])):
            continue
        offset = [0]*5
        for j, defect in enumerate(defects):
            offset.append(denominator*defect+5*offset[j+4]-10*offset[j+3]+10*offset[j+2]-5*offset[j+1]+offset[j])
        restrictions = [(row, sum(w*offset[i] for i, w in row)) for row in rows]
        if any(limit*sum(w for _, w in row if w < 0) >= rhs for row, rhs in restrictions):
            excluded += 1
            continue
        entries = []
        for start in product(range(q), repeat=5):
            sheets = list(start)
            for j, defect in enumerate(defects):
                y = 5*sheets[j+4]-10*sheets[j+3]+10*sheets[j+2]-5*sheets[j+1]+sheets[j]
                sheets.append((y-defect) % q)
            clauses = {}
            for row, rhs in restrictions:
                lower, upper = [0]*q, [0]*q
                for i, w in row:
                    (lower if w > 0 else upper)[sheets[i]] += w
                key = tuple(lower+upper)
                if rhs > limit * sum(lower):
                    continue
                if key not in clauses or rhs < clauses[key][0]:
                    clauses[key] = (rhs, row)
            entries.append((tuple(sheets), clauses))
        out[defects] = entries
    return excluded, out


def test(out, lows, highs):
    endpoints = lows+highs
    return all(any(sum(w*c for w,c in zip(weights,endpoints)) >= rhs
                   for weights,(rhs,_) in clause.items())
               for entries in out.values() for _,clause in entries)


def run(q, den, slack, shift):
    edge = den//16
    lim = edge+slack
    excluded, out = paths(q, den, lim)
    print(f'q={q} D={den} residue cap={lim} min length={edge-slack} lows<= {shift}; '
          f'{excluded} width-excluded and {list(out)} unresolved defect vectors', flush=True)
    count = 0
    best = edge*q
    best_set = None
    for lows in product(range(shift+1), repeat=q):
        if min(lows) != 0:
            continue
        for highs in product(range(edge-slack, lim+1), repeat=q):
            if min(h-l for l,h in zip(lows,highs)) < edge-slack or sum(highs)-sum(lows) <= best:
                continue
            count += 1
            if test(out,lows,highs):
                best = sum(highs)-sum(lows)
                best_set = (lows, highs)
                print(f'new density {Fraction(best,q*den)} endpoints {best_set}', flush=True)
    print(f'{count} improving candidates tested, best {Fraction(best,q*den)}, {best_set}', flush=True)
    return best_set


if __name__ == "__main__":
    run(*map(int,sys.argv[1:]))
