module

public import Wave4R10B8Certificate
public import IntervalBounds

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R10B8.Proof

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem r5_10_le_8 : Set.IsAPOfLengthFree.maxCard 5 10 ≤ 8 := by
  refine r_le_of_intervalCnf_unsat 10 8 [] (by decide +kernel)
    (by decide +kernel) (by decide +kernel) ?_ ?_
  · apply Wave4R10B8.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · simp

end Erdos142Kernel.Wave4R10B8.Proof

#print axioms Erdos142Kernel.Wave4R10B8.Proof.r5_10_le_8
