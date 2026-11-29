module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R10B8Data1

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLL (i : Nat) : Clause :=
  bif i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  bif i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  bif i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  bif i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  bif i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  bif i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  []

noncomputable def databaseLR (i : Nat) : Clause :=
  bif i == 6 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  bif i == 7 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  bif i == 8 then [(1, true), (10, true)] else
  bif i == 9 then [(0, true), (10, true)] else
  bif i == 10 then [(0, true), (1, true)] else
  bif i == 11 then [(4, true), (11, true)] else
  []

noncomputable def databaseL (i : Nat) : Clause :=
  bif i.blt 6 then databaseLL i else databaseLR i

noncomputable def databaseRL (i : Nat) : Clause :=
  bif i == 12 then [(3, true), (11, true)] else
  bif i == 13 then [(3, true), (4, true)] else
  bif i == 14 then [(11, false), (12, true)] else
  bif i == 15 then [(2, true), (12, true)] else
  bif i == 16 then [(2, true), (11, false)] else
  bif i == 17 then [(12, false), (13, true)] else
  []

noncomputable def databaseRR (i : Nat) : Clause :=
  bif i == 18 then [(10, false), (13, true)] else
  bif i == 19 then [(10, false), (12, false)] else
  bif i == 20 then [(6, true), (14, true)] else
  bif i == 21 then [(5, true), (14, true)] else
  bif i == 22 then [(5, true), (6, true)] else
  bif i == 23 then [(9, true), (15, true)] else
  []

noncomputable def databaseR (i : Nat) : Clause :=
  bif i.blt 18 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  bif i.blt 12 then databaseL i else databaseR i

end Erdos142Kernel.Wave4R10B8Data1
