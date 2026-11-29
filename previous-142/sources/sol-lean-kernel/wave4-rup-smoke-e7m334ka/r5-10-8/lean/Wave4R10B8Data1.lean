module

public import Rup

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R10B8Data1

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def databaseLLL (i : Nat) : Clause :=
  bif i == 0 then [(0, false), (1, false), (2, false), (3, false), (4, false)] else
  bif i == 1 then [(1, false), (2, false), (3, false), (4, false), (5, false)] else
  bif i == 2 then [(2, false), (3, false), (4, false), (5, false), (6, false)] else
  bif i == 3 then [(3, false), (4, false), (5, false), (6, false), (7, false)] else
  bif i == 4 then [(4, false), (5, false), (6, false), (7, false), (8, false)] else
  []

noncomputable def databaseLLR (i : Nat) : Clause :=
  bif i == 5 then [(5, false), (6, false), (7, false), (8, false), (9, false)] else
  bif i == 6 then [(0, false), (2, false), (4, false), (6, false), (8, false)] else
  bif i == 7 then [(1, false), (3, false), (5, false), (7, false), (9, false)] else
  bif i == 8 then [(1, true), (10, true)] else
  bif i == 9 then [(0, true), (10, true)] else
  bif i == 10 then [(0, true), (1, true)] else
  []

noncomputable def databaseLL (i : Nat) : Clause :=
  bif i.blt 5 then databaseLLL i else databaseLLR i

noncomputable def databaseLRL (i : Nat) : Clause :=
  bif i == 11 then [(4, true), (11, true)] else
  bif i == 12 then [(3, true), (11, true)] else
  bif i == 13 then [(3, true), (4, true)] else
  bif i == 14 then [(11, false), (12, true)] else
  bif i == 15 then [(2, true), (12, true)] else
  bif i == 16 then [(2, true), (11, false)] else
  []

noncomputable def databaseLRR (i : Nat) : Clause :=
  bif i == 17 then [(12, false), (13, true)] else
  bif i == 18 then [(10, false), (13, true)] else
  bif i == 19 then [(10, false), (12, false)] else
  bif i == 20 then [(6, true), (14, true)] else
  bif i == 21 then [(5, true), (14, true)] else
  bif i == 22 then [(5, true), (6, true)] else
  []

noncomputable def databaseLR (i : Nat) : Clause :=
  bif i.blt 17 then databaseLRL i else databaseLRR i

noncomputable def databaseL (i : Nat) : Clause :=
  bif i.blt 11 then databaseLL i else databaseLR i

noncomputable def databaseRLL (i : Nat) : Clause :=
  bif i == 23 then [(9, true), (15, true)] else
  bif i == 24 then [(8, true), (15, true)] else
  bif i == 25 then [(8, true), (9, true)] else
  bif i == 26 then [(15, false), (16, true)] else
  bif i == 27 then [(7, true), (16, true)] else
  []

noncomputable def databaseRLR (i : Nat) : Clause :=
  bif i == 28 then [(7, true), (15, false)] else
  bif i == 29 then [(16, false), (17, true)] else
  bif i == 30 then [(14, false), (17, true)] else
  bif i == 31 then [(14, false), (16, false)] else
  bif i == 32 then [(17, false), (18, true)] else
  bif i == 33 then [(13, false), (18, true)] else
  []

noncomputable def databaseRL (i : Nat) : Clause :=
  bif i.blt 28 then databaseRLL i else databaseRLR i

noncomputable def databaseRRL (i : Nat) : Clause :=
  bif i == 34 then [(13, false), (17, false)] else
  bif i == 35 then [(13, true)] else
  bif i == 36 then [(17, false)] else
  bif i == 37 then [(16, false)] else
  bif i == 38 then [(14, false)] else
  bif i == 39 then [(15, false)] else
  []

noncomputable def databaseRRR (i : Nat) : Clause :=
  bif i == 40 then [(7, true)] else
  bif i == 41 then [(6, true)] else
  bif i == 42 then [(5, true)] else
  bif i == 43 then [(9, true)] else
  bif i == 44 then [(8, true)] else
  bif i == 45 then [] else
  []

noncomputable def databaseRR (i : Nat) : Clause :=
  bif i.blt 40 then databaseRRL i else databaseRRR i

noncomputable def databaseR (i : Nat) : Clause :=
  bif i.blt 34 then databaseRL i else databaseRR i

noncomputable def database (i : Nat) : Clause :=
  bif i.blt 23 then databaseL i else databaseR i

end Erdos142Kernel.Wave4R10B8Data1
