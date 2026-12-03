#!/usr/bin/env python3
"""Generate closed arithmetic obligations for the Runge bound."""
from fractions import Fraction
import math
from pathlib import Path
import sympy as sp
import runge_search as search

work = Path(__file__).parent
t, x, h, m = search.t, search.x, search.h, search.m
_, limit, _ = map(int, (work / "runge_parameters.txt").read_text().splitlines()[0].split())
degree, multiplier_base, aux = search.auxiliary()
total = degree+4
assert total == 10
small_root = search.root[:total+1]
multiplier = multiplier_base[::-1]


def coeffs(expr, var):
    p = sp.Poly(expr, var)
    return [Fraction(p.nth(i)) for i in range(p.degree()+1)] if p else [Fraction(0)]


def add(a, b):
    return [(a[i] if i < len(a) else 0)+(b[i] if i < len(b) else 0)
            for i in range(max(len(a), len(b)))]


def mul(a, b):
    result = [Fraction(0)] * (len(a)+len(b)-1)
    for i, ca in enumerate(a):
        for j, cb in enumerate(b):
            result[i+j] += ca*cb
    return result


def strip(p):
    assert not any(p[:total+1])
    return p[total+1:]


f = sp.Poly(search.f.as_expr(), x)
fs = [coeffs(f.nth(j), t) for j in range(6)]
q = [None] * 5
q[4] = fs[5]
for j in reversed(range(4)):
    q[j] = add(fs[j+1], mul(small_root, q[j+1]))
disc = strip(add(fs[0], mul(small_root, q[0])))

aux_terms = [(int(c), i, j) for (i, j), c in sp.Poly(aux, h,m).terms()]
part = [[Fraction(0)]*(total-j+1) for j in range(4)]
for value, i, j in aux_terms:
    if j < 4:
        part[j][total-i-j] = Fraction(value)
rem = [strip(add(part[j], [-c for c in mul(multiplier, q[j])])) for j in range(4)]


def bound(p):
    return math.ceil(sum(abs(c)*Fraction(1,1000)**j for j, c in enumerate(p)))


assert sum(abs(c)*Fraction(1,1000)**j for j,c in enumerate(small_root)) < 2
ma, dfa = bound(multiplier), bound(disc)
ra = [bound(p) for p in rem]
assert ma*dfa + sum(16**j * ra[j] for j in range(4)) < limit


def lean_rat(c):
    c = Fraction(c)
    return str(c.numerator) if c.denominator == 1 else f"({c.numerator} / {c.denominator})"


def lean_list(p):
    return "[\n    " + ",\n    ".join(map(lean_rat, p)) + "]"


header = """namespace PascalSpanFive
namespace Tail

open Sieve Poly

"""
footer = """
end Tail
end PascalSpanFive
"""
data = "import RungePolyDef\nimport RungeSieveData.Parameters\n\n"+header
for name, series in [
    ("smallRoot", small_root), ("multiplier", multiplier),
    ("discrepancy", disc),
    *((f"f{j}", fs[j]) for j in range(5)),
    *((f"p{j}", part[j]) for j in range(4)),
    *((f"rem{j}", rem[j]) for j in range(4)),
]:
    data += f"def {name} : List ℚ := {lean_list(series)}\n\n"
data += """def q3 : List ℚ := add f4 smallRoot
def q2 : List ℚ := add f3 (mul smallRoot q3)
def q1 : List ℚ := add f2 (mul smallRoot q2)
def q0 : List ℚ := add f1 (mul smallRoot q1)
def substituted : List ℚ := add f0 (mul smallRoot q0)

"""
data += "def auxTerms : List Monomial :=\n  [" + ",\n   ".join(
    f"⟨{c}, {i}, {j}⟩" for c, i,j in aux_terms) + "]\n\n"
data += """def aux (h m : ℤ) := integerEval h m auxTerms

set_option maxRecDepth 10000 in
theorem aux_degree : (auxTerms.all fun u => decide (u.a+u.b ≤ 10)) = true := by
  decide +kernel

"""
for name, value in [("mulBound",ma),("discrepancyBound",dfa),*((f"remBound{j}", ra[j]) for j in range(4))]:
    data += f"def {name} : ℚ := {value}\n"
data += "\n"
for name, goal in [
    ("series_root", "substituted = List.replicate 11 0 ++ discrepancy"),
    *((f"series_rem{j}", f"sub p{j} (mul multiplier q{j}) = List.replicate 11 0 ++ rem{j}") for j in range(4)),
    ("smallRoot_bound", "absEval (1/1000) smallRoot ≤ 2"),
    ("multiplier_bound", "absEval (1/1000) multiplier ≤ mulBound"),
    ("discrepancy_bound", "absEval (1/1000) discrepancy ≤ discrepancyBound"),
    *((f"rem{j}_bound", f"absEval (1/1000) rem{j} ≤ remBound{j}") for j in range(4)),
    ("budget", "mulBound * discrepancyBound + remBound0 + 16 * remBound1 +\n"
     "    16^2 * remBound2 + 16^3 * remBound3 ≤ (cutoff : ℚ)"),
]:
    data += f"""set_option maxRecDepth 10000 in
set_option maxHeartbeats 30000000 in
theorem {name} : {goal} := by
  decide +kernel

"""
(work/"RungeTailData.lean").write_text(data + footer, encoding="utf-8")

field = sp.QQ.frac_field(h)
unscaled = math.prod(m+j for j in range(5))-h*math.prod(2*m-h+j for j in range(9,13))
up, vp, g = sp.gcdex(sp.Poly(unscaled,m,domain=field),sp.Poly(aux,m,domain=field))
assert g.as_expr() == 1
resultant = sp.Poly(sp.resultant(unscaled, aux, m), h)
if resultant.LC() < 0:
    resultant = -resultant
up = sp.Poly(sp.cancel(up.as_expr()*resultant.as_expr()),h,m)
vp = sp.Poly(sp.cancel(vp.as_expr()*resultant.as_expr()),h,m)
assert up.get_domain() == vp.get_domain() == sp.ZZ
assert not sp.Poly(up.as_expr()*unscaled+vp.as_expr()*aux-resultant.as_expr(),h,m)
shifted = sp.Poly(resultant.as_expr().subs(h, h+limit),h)
assert all(c > 0 for c in shifted.all_coeffs())


def lean_poly(p, names):
    terms = []
    for exp, coeff in p.terms():
        factors = [f"({coeff} : ℤ)"] + [name+(f"^{k}" if k>1 else "")
                  for name, k in zip(names,exp) if k]
        terms.append("*".join(factors))
    return " +\n    ".join(terms)


elimination = "import RungeTailData\n\n" + header
for name, poly, variables in [("leftBezout",up,["h","m"]),
                              ("rightBezout",vp,["h","m"]),("res",resultant,["h"])]:
    args = " ".join(variables)
    elimination += f"def {name} ({args} : ℤ) : ℤ :=\n  {lean_poly(poly, variables)}\n\n"
elimination += """end Tail
end PascalSpanFive
"""
(work/"RungeTailEliminationDef.lean").write_text(elimination, encoding="utf-8")

algebra = "import RungeTailEliminationDef\nimport RungeRange\n\n" + header
algebra += """set_option maxRecDepth 10000 in
set_option maxHeartbeats 15000000 in
theorem bezout (h m : ℤ) : leftBezout h m * curve h m + rightBezout h m * aux h m = res h := by
  norm_num [leftBezout,rightBezout,curve,aux,integerEval,auxTerms,res]
  ring

theorem res_pos {h : ℤ} (hh : cutoff ≤ h) : 0 < res h := by
  have hz : 0 ≤ h-cutoff := sub_nonneg.mpr hh
  calc
"""
algebra += f"""    res h = {lean_poly(shifted, ["(h-cutoff)"])} := by
        norm_num [res,cutoff]
        ring
    _ > 0 := by positivity
"""
(work/"RungeTailElimination.lean").write_text(algebra + footer, encoding="utf-8")
