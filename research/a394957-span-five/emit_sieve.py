#!/usr/bin/env python3
"""Emit sharded Lean certificates from the exact C++ interval scan."""
from fractions import Fraction
import math
from pathlib import Path

work = Path(__file__).parent
parameters = (work / "runge_parameters.txt").read_text().splitlines()
start, end, tolerance = map(int, parameters[0].split())
alpha, beta = (Fraction(*map(int, row.split())) for row in parameters[1:3])
denominator = math.lcm(alpha.denominator, beta.denominator)
slope, intercept = int(alpha * denominator), int(beta * denominator)
rows = []
log = (work / "runge_sieve.log").read_text().splitlines()
if not log[-1].endswith(" solutions=0"):
    raise ArithmeticError("sieve has no completed exclusion")
for line in log[1:-1]:
    lower, upper, p, q, inverse, left, right, _ = map(int, line.split())
    cofactor, r = divmod(1 - p * inverse, q)
    if r != 0:
        raise ArithmeticError("the supplied inverse is invalid")
    rows.append("⟨" + ", ".join(map(str, (lower, upper, p, q, inverse, cofactor, left, right))) + "⟩")

path = work / "RungeSieveData"
path.mkdir(exist_ok=True)
(path / "Parameters.lean").write_text(f"""import RungeSieveDef

namespace PascalSpanFive
namespace Sieve

def parameters : Parameters :=
  ⟨{denominator},
   {slope},
   {intercept},
   {tolerance}⟩

def start : ℤ := {start}
def cutoff : ℤ := {end}

end Sieve
end PascalSpanFive
""", encoding="utf-8")

batch_names = []
size = 5
for offset in range(0, len(rows), size):
    name = f"Batch{offset//size:02}"
    batch_names.append(name)
    row_data = ",\n     ".join(rows[offset:offset+size])
    (path / f"{name}.lean").write_text(f"""import RungeSieveData.Parameters

namespace PascalSpanFive
namespace Sieve

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
def {name.lower()} : Batch parameters where
  rows :=
    [{row_data}]
  checked := by decide +kernel

end Sieve
end PascalSpanFive
""", encoding="utf-8")

imports = "\n".join(f"import RungeSieveData.{name}" for name in batch_names)
batch_list = ", ".join(name.lower() for name in batch_names)
(work / "RungeSieveData.lean").write_text(f"""import RungeSieve
{imports}

namespace PascalSpanFive
namespace Sieve

private def batches : List (Batch parameters) := [{batch_list}]

private def rows : List Row := batches.flatMap Batch.rows

set_option maxRecDepth 10000 in
private theorem cover : partition start cutoff rows = true := by
  decide +kernel

theorem reject_bounded {{h m : ℤ}} (hlo : start ≤ h) (hhi : h ≤ cutoff)
    (ha : parameters.Close h m) : curve h m ≠ 0 := by
  obtain ⟨s, hs, left, right⟩ := partition_covers cover hlo hhi
  have ⟨valid, checked⟩ := Batch.row_certificate hs
  exact reject (by decide : 0 < parameters.denominator) valid checked left right ha

end Sieve
end PascalSpanFive

#print axioms PascalSpanFive.Sieve.reject_bounded
""", encoding="utf-8")
