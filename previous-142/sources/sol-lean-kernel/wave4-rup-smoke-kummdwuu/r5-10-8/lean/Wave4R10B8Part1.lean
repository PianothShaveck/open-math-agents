module

public import Wave4R10B8Database

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R10B8

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

private theorem block35 {env : Nat → Bool}
    (prior : PrefixSat database env 35) : PrefixSat database env 43 :=
  Rup.checkBlock_sound prior
    [
      [17, 18, 14, 15, 8, 9, 11, 12, 0],
      [35, 34],
      [36, 29],
      [36, 30],
      [37, 26],
      [37, 27],
      [38, 20],
      [38, 21]
    ] (by decide +kernel)

private theorem block43 {env : Nat → Bool}
    (prior : PrefixSat database env 43) : PrefixSat database env 46 :=
  Rup.checkBlock_sound prior
    [
      [39, 23],
      [39, 24],
      [42, 41, 40, 44, 43, 5]
    ] (by decide +kernel)

private theorem blocks35 {env : Nat → Bool}
    (prior : PrefixSat database env 35) : PrefixSat database env 46 :=
  block43 (block35 (prior))

theorem through46 {env : Nat → Bool}
    (pref : PrefixSat database env 35) : PrefixSat database env 46 := by
  have pref1 := blocks35 pref
  exact pref1

end Erdos142Kernel.Wave4R10B8
