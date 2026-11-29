module

public import Wave3IntervalBounds
import Wave3R55TailCertificate

@[expose] public section

/-! Extend the interval bounds to 55 and 60 using forced terminal points. -/

namespace Erdos142Kernel

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem r5_55_le_36 : Set.IsAPOfLengthFree.maxCard 5 55 ≤ 36 := by
  refine r_le_of_intervalCnf_unsat 55 36 [53, 54] (by decide +kernel) (by decide +kernel)
    (by decide +kernel) ?_ ?_
  · apply Wave3R55TailCertificate.unsat _ (by decide +kernel)
    unfold Rup.inputsMatch
    decide +kernel
  · intro S inc free hcard i hi
    have htail := tail_subset_of_prefix_bound inc free r5_53_le_35 (by omega)
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hi
    exact ⟨by omega, htail (Finset.mem_Icc.mpr ⟨by omega, by omega⟩)⟩

theorem r5_60_le_40 : Set.IsAPOfLengthFree.maxCard 5 60 ≤ 40 := by
  apply r_le_of_card_le
  intro S inc free
  by_contra! large
  have htail := tail_subset_of_prefix_bound inc free r5_55_le_36 (by omega)
  apply five_forbidden S free 56 1 (by decide +kernel)
  intro j
  have hj := j.isLt
  exact htail (Finset.mem_Icc.mpr (by omega))

end Erdos142Kernel
