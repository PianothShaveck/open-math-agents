import Mathlib

open Finset

namespace Erdos142FixedStepPacking

/-- In a four-term-progression-free set, all triples of a fixed positive step
are disjoint. -/
theorem count_fixed_step (A : Finset ℕ) (t : ℕ) (ht : 0 < t)
    (hfree : ∀ x d : ℕ, 0 < d → x ∈ A → x + d ∈ A →
      x + 2 * d ∈ A → x + 3 * d ∉ A) :
    3 * (A.filter fun x => x + t ∈ A ∧ x + 2 * t ∈ A).card ≤ A.card := by
  let S := A.filter fun x => x + t ∈ A ∧ x + 2 * t ∈ A
  let f : ℕ × Fin 3 → ℕ := fun p => p.1 + p.2.val * t
  have hdisjoint {x y : ℕ} (hx : x ∈ S) (hy : y ∈ S) (hlt : x < y)
      (i j : Fin 3) : f (x, i) ≠ f (y, j) := by
    obtain ⟨hx₀, hx₁, hx₂⟩ := mem_filter.mp hx
    obtain ⟨_, hy₁, hy₂⟩ := mem_filter.mp hy
    intro he
    have hgap : y = x + t ∨ y = x + 2 * t := by
      fin_cases i <;> fin_cases j <;> simp [f, Fin.reduceFinMk] at he <;> omega
    rcases hgap with rfl | rfl
    · exact hfree x t ht hx₀ hx₁ hx₂ (by convert hy₂ using 1 <;> omega)
    · exact hfree x t ht hx₀ hx₁ hx₂ (by convert hy₁ using 1 <;> omega)
  have hinj : Set.InjOn f (↑(S ×ˢ (univ : Finset (Fin 3)))) := by
    rintro ⟨x, i⟩ hx ⟨y, j⟩ hy he
    have hxS := (mem_product.mp hx).1
    have hyS := (mem_product.mp hy).1
    rcases lt_trichotomy x y with hlt | rfl | hgt
    · exact (hdisjoint hxS hyS hlt i j he).elim
    · congr 1
      apply Fin.ext
      exact (Nat.mul_right_cancel ht (Nat.add_left_cancel he))
    · exact (hdisjoint hyS hxS hgt j i he.symm).elim
  have hsub : (S ×ˢ (univ : Finset (Fin 3))).image f ⊆ A := by
    intro z hz
    obtain ⟨⟨x, i⟩, hxi, rfl⟩ := mem_image.mp hz
    obtain ⟨hx₀, hx₁, hx₂⟩ := mem_filter.mp (mem_product.mp hxi).1
    fin_cases i
    · simpa [f, Fin.reduceFinMk] using hx₀
    · simpa [f, Fin.reduceFinMk] using hx₁
    · simpa [f, Fin.reduceFinMk] using hx₂
  have hcard := card_le_card hsub
  rw [card_image_of_injOn hinj, card_product] at hcard
  simpa [S, Nat.mul_comm] using hcard

end Erdos142FixedStepPacking

#print axioms Erdos142FixedStepPacking.count_fixed_step
