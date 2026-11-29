module

public import Wave4R10B8Database

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R10B8

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

private theorem block43 {env : Nat → Bool}
    (prior : PrefixSat database env 43) : PrefixSat database env 46 :=
  Rup.checkBlock_sound prior
    [
      [39, 23],
      [39, 24],
      [42, 41, 40, 44, 43, 5]
    ] (by decide +kernel)

private theorem blocks43 {env : Nat → Bool}
    (prior : PrefixSat database env 43) : PrefixSat database env 46 :=
  block43 (prior)

theorem through46 {env : Nat → Bool}
    (pref : PrefixSat database env 43) : PrefixSat database env 46 := by
  have pref1 := blocks43 pref
  exact pref1

end Erdos142Kernel.Wave4R10B8
