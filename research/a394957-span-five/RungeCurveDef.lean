import Mathlib.Data.Int.Basic

namespace PascalSpanFive

def curve (h m : ℤ) : ℤ :=
  let d := 2 * m - h + 9
  m * (m + 1) * (m + 2) * (m + 3) * (m + 4) -
    h * d * (d + 1) * (d + 2) * (d + 3)

end PascalSpanFive
