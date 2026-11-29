module

public import Wave4R75B48Certificate
public import IntervalBounds

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R75B48.Proof

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem r5_75_le_48 : Set.IsAPOfLengthFree.maxCard 5 75 ≤ 48 := by
  refine r_le_of_intervalCnf_unsat 75 48 [] (by decide +kernel)
    (by decide +kernel) (by decide +kernel) ?_ ?_
  · apply Wave4R75B48.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · simp

end Erdos142Kernel.Wave4R75B48.Proof

#print axioms Erdos142Kernel.Wave4R75B48.Proof.r5_75_le_48
