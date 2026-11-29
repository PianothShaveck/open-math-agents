module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R10B8Data2

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLL (i : Nat) : Clause :=
  bif i == 0 then [(8, true), (15, true)] else
  bif i == 1 then [(8, true), (9, true)] else
  bif i == 2 then [(15, false), (16, true)] else
  bif i == 3 then [(7, true), (16, true)] else
  bif i == 4 then [(7, true), (15, false)] else
  []

noncomputable def databaseLR (i : Nat) : Clause :=
  bif i == 5 then [(16, false), (17, true)] else
  bif i == 6 then [(14, false), (17, true)] else
  bif i == 7 then [(14, false), (16, false)] else
  bif i == 8 then [(17, false), (18, true)] else
  bif i == 9 then [(13, false), (18, true)] else
  bif i == 10 then [(13, false), (17, false)] else
  []

noncomputable def databaseL (i : Nat) : Clause :=
  bif i.blt 5 then databaseLL i else databaseLR i

noncomputable def databaseRL (i : Nat) : Clause :=
  bif i == 11 then [(13, true)] else
  bif i == 12 then [(17, false)] else
  bif i == 13 then [(16, false)] else
  bif i == 14 then [(14, false)] else
  bif i == 15 then [(15, false)] else
  []

noncomputable def databaseRR (i : Nat) : Clause :=
  bif i == 16 then [(7, true)] else
  bif i == 17 then [(6, true)] else
  bif i == 18 then [(5, true)] else
  bif i == 19 then [(9, true)] else
  bif i == 20 then [(8, true)] else
  bif i == 21 then [] else
  []

noncomputable def databaseR (i : Nat) : Clause :=
  bif i.blt 16 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  bif i.blt 11 then databaseL i else databaseR i

end Erdos142Kernel.Wave4R10B8Data2
