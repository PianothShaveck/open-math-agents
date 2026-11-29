module

public import SmallIntervalBounds
import Wave3R35Certificate
import Wave3R40Certificate
import Wave3R53TailCertificate

@[expose] public section

/-! Unconditional interval bounds used by the strong104 encoding. -/

namespace Erdos142Kernel

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem r5_5_le_4 : Set.IsAPOfLengthFree.maxCard 5 5 ≤ 4 := by
  apply r_le_of_card_le
  intro S inc free
  by_contra! large
  have full : S = Finset.Icc 1 5 :=
    Finset.eq_of_subset_of_card_le inc (by rw [Nat.card_Icc]; omega)
  apply five_forbidden S free 1 1 (by decide +kernel)
  intro j
  have hj := j.isLt
  rw [full]
  exact Finset.mem_Icc.mpr (by omega)

theorem r5_35_le_24 : Set.IsAPOfLengthFree.maxCard 5 35 ≤ 24 := by
  refine r_le_of_intervalCnf_unsat 35 24 [] (by decide +kernel) (by decide +kernel)
    (by decide +kernel) ?_ ?_
  · apply Wave3R35Certificate.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · simp

theorem r5_40_le_28 : Set.IsAPOfLengthFree.maxCard 5 40 ≤ 28 := by
  refine r_le_of_intervalCnf_unsat 40 28 [] (by decide +kernel) (by decide +kernel)
    (by decide +kernel) ?_ ?_
  · apply Wave3R40Certificate.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · simp

theorem r5_53_le_35 : Set.IsAPOfLengthFree.maxCard 5 53 ≤ 35 := by
  refine r_le_of_intervalCnf_unsat 53 35 [50, 51, 52] (by decide +kernel) (by decide +kernel)
    (by decide +kernel) ?_ ?_
  · apply Wave3R53TailCertificate.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · intro S inc free hcard i hi
    have htail := tail_subset_of_prefix_bound inc free r5_50_le_33 (by omega)
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hi
    exact ⟨by omega, htail (Finset.mem_Icc.mpr ⟨by omega, by omega⟩)⟩

end Erdos142Kernel
