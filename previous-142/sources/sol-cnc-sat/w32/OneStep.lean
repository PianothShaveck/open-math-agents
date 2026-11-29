import FormalConjecturesForMathlib.Combinatorics.AP.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.NormNum
import Witness109

namespace Erdos142W32

open Finset

/-- Deleting the right endpoint loses at most one element and preserves AP freedom. -/
theorem upper_succ (N cap : ℕ) (h : Set.IsAPOfLengthFree.maxCard 5 N ≤ cap) :
    Set.IsAPOfLengthFree.maxCard 5 (N + 1) ≤ cap + 1 := by
  unfold Set.IsAPOfLengthFree.maxCard
  apply csSup_le
  · refine ⟨0, ∅, empty_subset _, ?_, by simp⟩
    intro T hT hAP
    by_contra! hlarge
    have hempty : T = ∅ := Set.subset_empty_iff.mp (by simpa using hT)
    subst T
    exact Set.not_isAPOfLength_empty (lt_trans (by norm_num) hlarge) hAP
  · rintro _ ⟨S, hS, hfree, rfl⟩
    let T := S.erase (N + 1)
    have hT : T ⊆ Icc 1 N := by
      intro x hx
      have hx' := mem_erase.mp hx
      have bounds := mem_Icc.mp (hS hx'.2)
      exact mem_Icc.mpr ⟨bounds.1, by omega⟩
    have hfreeT : (T : Set ℕ).IsAPOfLengthFree 5 := by
      intro U hUT
      exact hfree U (fun x hx => (mem_erase.mp (hUT hx)).2)
    have hcardT : T.card ≤ Set.IsAPOfLengthFree.maxCard 5 N := by
      apply le_csSup
      · refine ⟨N, ?_⟩
        rintro _ ⟨A, hA, _, rfl⟩
        exact (card_le_card hA).trans (by simp)
      · exact ⟨T, hT, hfreeT, rfl⟩
    have hcardS : S.card ≤ T.card + 1 := by
      by_cases hs : N + 1 ∈ S
      · exact le_of_eq (card_erase_add_one hs).symm
      · simp [T, erase_eq_of_notMem hs]
    omega

theorem exact_108_of_upper_108 (h : Set.IsAPOfLengthFree.maxCard 5 108 ≤ 65) :
    Set.IsAPOfLengthFree.maxCard 5 108 = 65 := by
  apply Nat.le_antisymm h
  refine lower_105.trans ?_
  unfold Set.IsAPOfLengthFree.maxCard
  apply csSup_le
  · refine ⟨0, ∅, empty_subset _, ?_, by simp⟩
    intro T hT hAP
    have hempty : T = ∅ := Set.subset_empty_iff.mp (by simpa using hT)
    subst T
    exact (Set.not_isAPOfLength_empty (by norm_num) hAP).elim
  · rintro _ ⟨S, hS, hfree, rfl⟩
    apply le_csSup
    · refine ⟨108, ?_⟩
      rintro _ ⟨A, hA, _, rfl⟩
      exact (card_le_card hA).trans (by simp)
    · refine ⟨S, ?_, hfree, rfl⟩
      intro x hx
      obtain ⟨lo, hi⟩ := mem_Icc.mp (hS hx)
      exact mem_Icc.mpr ⟨lo, hi.trans (by decide +kernel)⟩

theorem upper_109_of_upper_108 (h : Set.IsAPOfLengthFree.maxCard 5 108 ≤ 65) :
    Set.IsAPOfLengthFree.maxCard 5 109 ≤ 66 :=
  upper_succ 108 65 h

theorem exact_109_of_upper_108 (h : Set.IsAPOfLengthFree.maxCard 5 108 ≤ 65) :
    Set.IsAPOfLengthFree.maxCard 5 109 = 66 :=
  Nat.le_antisymm (upper_109_of_upper_108 h) offline_lower_109

theorem upper_110_of_upper_109 (h : Set.IsAPOfLengthFree.maxCard 5 109 ≤ 66) :
    Set.IsAPOfLengthFree.maxCard 5 110 ≤ 67 :=
  upper_succ 109 66 h

theorem upper_111_of_upper_110 (h : Set.IsAPOfLengthFree.maxCard 5 110 ≤ 67) :
    Set.IsAPOfLengthFree.maxCard 5 111 ≤ 68 :=
  upper_succ 110 67 h

theorem upper_112_of_upper_111 (h : Set.IsAPOfLengthFree.maxCard 5 111 ≤ 68) :
    Set.IsAPOfLengthFree.maxCard 5 112 ≤ 69 :=
  upper_succ 111 68 h

end Erdos142W32

#print axioms Erdos142W32.exact_108_of_upper_108
#print axioms Erdos142W32.upper_109_of_upper_108
#print axioms Erdos142W32.exact_109_of_upper_108
#print axioms Erdos142W32.upper_110_of_upper_109
#print axioms Erdos142W32.upper_111_of_upper_110
#print axioms Erdos142W32.upper_112_of_upper_111
