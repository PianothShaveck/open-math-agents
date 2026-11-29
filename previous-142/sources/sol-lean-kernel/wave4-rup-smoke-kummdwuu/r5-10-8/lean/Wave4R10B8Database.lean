module

public import Wave4R10B8Data1

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R10B8

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

noncomputable def database (i : Nat) : Clause :=
  Wave4R10B8Data1.database i

end Erdos142Kernel.Wave4R10B8
