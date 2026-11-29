module

public import IntervalBounds
import R23Certificate
import R24Certificate
import R48Certificate
import R50Certificate
import R53Certificate

@[expose] public section

/-! Pure-kernel bounds for finite 5-AP-free sets.

In `FormalConjectures.ErdosProblems.«142»`, `Erdos142.r` abbreviates
`Set.IsAPOfLengthFree.maxCard`. -/

namespace Erdos142Kernel

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem r5_23_le_16 : Set.IsAPOfLengthFree.maxCard 5 23 ≤ 16 := by
  refine r_le_of_intervalCnf_unsat 23 16 [] (by decide +kernel) (by decide +kernel)
    (by decide +kernel) ?_ ?_
  · apply R23Certificate.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · simp

theorem r5_24_le_17 : Set.IsAPOfLengthFree.maxCard 5 24 ≤ 17 := by
  refine r_le_of_intervalCnf_unsat 24 17 [] (by decide +kernel) (by decide +kernel)
    (by decide +kernel) ?_ ?_
  · apply R24Certificate.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · simp

theorem r5_48_le_32 : Set.IsAPOfLengthFree.maxCard 5 48 ≤ 32 := by
  refine r_le_of_intervalCnf_unsat 48 32 [] (by decide +kernel) (by decide +kernel)
    (by decide +kernel) ?_ ?_
  · apply R48Certificate.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · simp

theorem r5_50_le_33 : Set.IsAPOfLengthFree.maxCard 5 50 ≤ 33 := by
  refine r_le_of_intervalCnf_unsat 50 33 [] (by decide +kernel) (by decide +kernel)
    (by decide +kernel) ?_ ?_
  · apply R50Certificate.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · simp

theorem r5_53_le_36 : Set.IsAPOfLengthFree.maxCard 5 53 ≤ 36 := by
  refine r_le_of_intervalCnf_unsat 53 36 [48, 49, 50, 51, 52] (by decide +kernel) (by decide +kernel)
    (by decide +kernel) ?_ ?_
  · apply R53Certificate.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · intro S inc free hcard i hi
    have htail := tail_subset_of_prefix_bound inc free r5_48_le_32 (by omega)
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hi
    exact ⟨by omega, htail (Finset.mem_Icc.mpr ⟨by omega, by omega⟩)⟩

end Erdos142Kernel

#print axioms Erdos142Kernel.r5_23_le_16
#print axioms Erdos142Kernel.r5_24_le_17
#print axioms Erdos142Kernel.r5_48_le_32
#print axioms Erdos142Kernel.r5_50_le_33
#print axioms Erdos142Kernel.r5_53_le_36
