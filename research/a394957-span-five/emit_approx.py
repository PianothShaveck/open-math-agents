#!/usr/bin/env python3
"""Generate the six exact coefficients for the rational line approximation."""
from fractions import Fraction
import math
from pathlib import Path
import sympy as sp

work = Path(__file__).parent
parameters = (work / "runge_parameters.txt").read_text().splitlines()
start, end, tolerance = map(int, parameters[0].split())
assert start == 1000 and tolerance == 35
alpha, beta = (Fraction(*map(int, row.split())) for row in parameters[1:3])
denominator = math.lcm(alpha.denominator, beta.denominator)
slope, intercept = int(alpha * denominator), int(beta * denominator)
t = sp.Symbol("t")
a = slope + intercept*t
poly = sp.Poly(math.prod(a + j*denominator*t for j in range(5))
               - denominator * math.prod(2*a - denominator + j*denominator*t
                                         for j in range(9, 13)), t)
coefficients = [int(poly.nth(i)) for i in range(6)]
budget = abs(coefficients[0])*end**2 + abs(coefficients[1])*end
budget += sum(Fraction(abs(coefficients[i]), 1000**(i-2)) for i in range(2, 6))
assert budget < 12000*tolerance*denominator**5
definitions = "\n".join(f"def c{i} : ℤ := {value}" for i, value in enumerate(coefficients))
(work / "RungeApproxData.lean").write_text(f"""import RungeScaled
import RungeSieveData.Parameters
import Mathlib.Algebra.Order.Ring.Abs

namespace PascalSpanFive
namespace Approx

open Sieve

noncomputable def approx (t : ℝ) : ℝ :=
  ((parameters.slope : ℝ)+(parameters.intercept : ℝ)*t)/parameters.denominator

{definitions}

theorem residual (t : ℝ) :
    (parameters.denominator : ℝ)^5 * scaled t (approx t) =
      (c0 : ℝ)+(c1 : ℝ)*t+(c2 : ℝ)*t^2+(c3 : ℝ)*t^3+(c4 : ℝ)*t^4+(c5 : ℝ)*t^5 := by
  norm_num [parameters, scaled, approx, c0,c1,c2,c3,c4,c5]
  ring

theorem budget :
    |(c0 : ℝ)| * (cutoff : ℝ)^2 + |(c1 : ℝ)| * (cutoff : ℝ) + |(c2 : ℝ)| +
      |(c3 : ℝ)| / 1000 + |(c4 : ℝ)| / 1000^2 + |(c5 : ℝ)| / 1000^3 ≤
      12000*(parameters.tolerance : ℝ)*(parameters.denominator : ℝ)^5 := by
  norm_num [parameters, cutoff, c0,c1,c2,c3,c4,c5]

end Approx
end PascalSpanFive
""", encoding="utf-8")
