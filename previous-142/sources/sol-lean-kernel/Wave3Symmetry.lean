module

public import CenteredBounds

@[expose] public section

/-! Reflection symmetry at the odd cardinality 69. -/

namespace Erdos142Kernel

open Finset

theorem asymPairs_card_eq_zero_of_reflection (S : Finset ℕ)
    (refl : ∀ x ∈ Icc 1 117, x ∈ S ↔ 118 - x ∈ S) : (asymPairs S).card = 0 := by
  rw [asymPairs, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro r hr
  simp only [mem_Icc] at hr
  have hiff := refl (59 - r) (mem_Icc.mpr ⟨by omega, by omega⟩)
  rw [show 118 - (59 - r) = 59 + r by omega] at hiff
  simp [hiff]

theorem symmetric_mid0_card_even (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (mid : 59 ∉ S) (refl : ∀ x ∈ Icc 1 117, x ∈ S ↔ 118 - x ∈ S) :
    S.card % 2 = 0 := by
  have hcard := card_decomp_117 S inc
  simp only [if_neg mid, zero_add, asymPairs_card_eq_zero_of_reflection S refl, add_zero] at hcard
  omega

theorem symmetric_117_card_ne_69 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (refl : ∀ x ∈ Icc 1 117, x ∈ S ↔ 118 - x ∈ S) : S.card ≠ 69 := by
  by_cases mid : 59 ∈ S
  · have h := symmetric_mid1_le_61 S inc free mid refl
    omega
  · have h := symmetric_mid0_card_even S inc mid refl
    omega

end Erdos142Kernel
