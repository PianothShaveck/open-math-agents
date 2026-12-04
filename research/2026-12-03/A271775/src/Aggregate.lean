import SquareCoverage
import Coverage

namespace A271775MultiplicityBits

theorem pairInterval_of_check {step sq pairs lo len}
    (hs : ∀ a < step, ∀ p < 2, SquareBucketSound step a p (sq a p))
    (h : pairChecked step sq pairs lo len = true) :
    PairInterval step pairs lo (lo+len) := by
  intro r hlo hhi hr
  have he := of_decide_eq_true (List.all_eq_true.mp h r
    (List.mem_range'.2 ⟨r-lo,by omega,by omega⟩))
  rw [he]
  exact buildPairTableRow_sound hr hs

theorem emptyCoverage (step r : ℕ) : IntervalCovered step r 0 0 := by
  intro i _ hi
  omega

def ModeCovered (step : ℕ) (rows : ℕ → ℕ) (lo hi : ℕ) : Prop :=
  ∀ r, lo ≤ r → r < hi → IntervalCovered step r 0 (rows r)

theorem modeLeaf {step r rows} (h : IntervalCovered step r 0 (rows r)) :
    ModeCovered step rows r (r+1) := by
  intro a hlo hhi
  have : a = r := by omega
  subst a
  exact h

theorem joinModes {step rows lo mid hi}
    (left : ModeCovered step rows lo mid) (right : ModeCovered step rows mid hi) :
    ModeCovered step rows lo hi := by
  intro r hlo hhi
  by_cases h : r < mid
  · exact left r hlo h
  · exact right r (by omega) hhi

end A271775MultiplicityBits
