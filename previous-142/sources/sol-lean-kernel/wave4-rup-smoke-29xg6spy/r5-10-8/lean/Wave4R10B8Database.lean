module

public import Wave4R10B8Data1
public import Wave4R10B8Data2

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R10B8

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def database (i : Nat) : Clause :=
  (bif i.blt 24 then Wave4R10B8Data1.database i else Wave4R10B8Data2.database (i - 24))

end Erdos142Kernel.Wave4R10B8
