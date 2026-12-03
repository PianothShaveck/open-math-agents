#!/usr/bin/env python3
"""Find small integer brackets; Lean checks the signs on both sides."""
import math
from pathlib import Path

work = Path(__file__).parent


def curve(h, m):
    d = 2 * m - h + 9
    return math.prod(range(m, m+5)) - h * math.prod(range(d, d+4))


def bracket(h):
    lo, hi = 2*h, 81*h+1
    assert curve(h, lo) < 0 < curve(h, hi)
    while hi - lo > 1:
        middle = (lo + hi) // 2
        value = curve(h, middle)
        if value == 0:
            raise ArithmeticError(f"integral root {(h, middle)}")
        if value < 0:
            lo = middle
        else:
            hi = middle
    return lo


rows = [str(bracket(h)) for h in range(2, 1000)]
lines = ",\n   ".join(", ".join(rows[i:i+10]) for i in range(0, len(rows), 10))
(work / "RungeSmallData.lean").write_text(f"""import RungeSmallDef

namespace PascalSpanFive
namespace Small

def cuts : List ℤ :=
  [{lines}]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 10000000 in
theorem cuts_ok : checkCuts 2 cuts = true := by
  decide +kernel

set_option maxRecDepth 10000 in
theorem count_cuts : cuts.length = 998 := by
  decide +kernel

theorem one_ok : oneCheck = true := by
  decide +kernel

end Small
end PascalSpanFive
""", encoding="utf-8")
