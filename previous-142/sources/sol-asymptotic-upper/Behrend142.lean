module

public import FormalConjectures.ErdosProblems.«142»
public import Mathlib.Combinatorics.Additive.AP.Three.Behrend

@[expose] public section

/-!
# Behrend's lower bound for the extremal function in Erdős Problem 142

Mathlib states the bound for `rothNumberNat`. The bridge uses the equality of
the two three-term-progression predicates on subsets of the natural numbers.
-/

namespace Erdos142

open Finset Real

theorem threeAPFree_iff_isAPOfLengthFree (A : Set ℕ) :
    ThreeAPFree A ↔ A.IsAPOfLengthFree 3 := by
  constructor
  · intro hf T hsub hT
    obtain ⟨a, d, hcard, hT⟩ := hT
    have term (i : ℕ) (hi : i < 3) : a + i * d ∈ A := by
      apply hsub
      rw [hT]
      exact ⟨i, by exact_mod_cast hi, by simp⟩
    have h0 : a ∈ A := by simpa using term 0 (by decide)
    have h1 : a + d ∈ A := by simpa using term 1 (by decide)
    have h2 : a + 2 * d ∈ A := term 2 (by decide)
    have he := hf h0 h1 h2 (by omega)
    have hd : d = 0 := by omega
    have hs : T = {a} := by
      rw [hT, hd]
      ext x
      constructor
      · rintro ⟨i, _, rfl⟩
        simp
      · intro hx
        exact ⟨0, by decide, by simpa using hx.symm⟩
    rw [hs] at hcard
    simp at hcard
  · intro hf a ha b hb c hc hmid
    have noIncreasing (x y z : ℕ) (hx : x ∈ A) (hy : y ∈ A) (hz : z ∈ A)
        (hxy : x < y) (hm : x + z = y + y) : False := by
      let d := y - x
      have hxyz : x < z ∧ y < z := by omega
      have hT : ({x, y, z} : Set ℕ).IsAPOfLength 3 := by
        refine ⟨x, d, ?_, ?_⟩
        · have heq : ({x, y, z} : Set ℕ) = ↑({x, y, z} : Finset ℕ) := by
            simp only [Finset.coe_insert, Finset.coe_singleton]
          rw [heq, ENat.card_coe_set_eq, Set.encard_coe_eq_coe_finsetCard]
          have hx' : x ∉ ({y, z} : Finset ℕ) := by simp [hxy.ne, hxyz.1.ne]
          have hy' : y ∉ ({z} : Finset ℕ) := by simp [hxyz.2.ne]
          rw [Finset.card_insert_of_notMem hx', Finset.card_insert_of_notMem hy']
          simp
        · ext t
          constructor
          · simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
            rintro (rfl | rfl | rfl)
            · exact ⟨0, by decide, by simp⟩
            · exact ⟨1, by decide, by simp [d, Nat.add_sub_of_le hxy.le]⟩
            · exact ⟨2, by decide, by simp only [nsmul_eq_mul]; dsimp [d]; omega⟩
          · rintro ⟨i, hi, rfl⟩
            have hi' : i < 3 := by exact_mod_cast hi
            have terms : x + i • d = x ∨ x + i • d = y ∨ x + i • d = z := by
              interval_cases i
              · left
                simp
              · right
                left
                simp only [one_nsmul]
                dsimp [d]
                omega
              · right
                right
                simp only [nsmul_eq_mul]
                dsimp [d]
                omega
            simpa only [Set.mem_insert_iff, Set.mem_singleton_iff] using terms
      have hsub : ({x, y, z} : Set ℕ) ⊆ A := by
        intro t ht
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ht
        rcases ht with rfl | rfl | rfl
        · exact hx
        · exact hy
        · exact hz
      exact (by decide : ¬ (3 : ℕ∞) ≤ 1) (hf _ hsub hT)
    rcases lt_trichotomy a b with hab | hab | hba
    · exact (noIncreasing a b c ha hb hc hab hmid).elim
    · exact hab
    · exact (noIncreasing c b a hc hb ha (by omega) (by omega)).elim

theorem r_three_eq_addRothNumber (N : ℕ) : r 3 N = addRothNumber (Icc 1 N) := by
  unfold r Set.IsAPOfLengthFree.maxCard
  apply le_antisymm
  · refine csSup_le ⟨0, ∅, empty_subset _, (threeAPFree_iff_isAPOfLengthFree _).mp
      (by simp), rfl⟩ ?_
    rintro _ ⟨S, hS, hfree, rfl⟩
    exact ((threeAPFree_iff_isAPOfLengthFree _).mpr hfree).le_addRothNumber hS
  · obtain ⟨S, hS, hcard, hfree⟩ := addRothNumber_spec (Icc 1 N)
    rw [← hcard]
    refine le_csSup ⟨N, ?_⟩ ⟨S, hS, (threeAPFree_iff_isAPOfLengthFree _).mp hfree, rfl⟩
    rintro _ ⟨T, hT, _, rfl⟩
    simpa using Finset.card_le_card hT

theorem r_three_eq_rothNumberNat (N : ℕ) : r 3 N = rothNumberNat N := by
  rw [r_three_eq_addRothNumber, ← Finset.Ico_add_one_right_eq_Icc, addRothNumber_Ico]
  simp

/-- Behrend's bound in the exact interval convention of `Erdos142.r`. -/
theorem behrend_lower_bound (N : ℕ) :
    (N : ℝ) * exp (-4 * sqrt (log N)) ≤ (r 3 N : ℝ) := by
  rw [r_three_eq_rothNumberNat]
  exact Behrend.roth_lower_bound

end Erdos142

#print axioms Erdos142.threeAPFree_iff_isAPOfLengthFree
#print axioms Erdos142.r_three_eq_addRothNumber
#print axioms Erdos142.r_three_eq_rothNumberNat
#print axioms Erdos142.behrend_lower_bound
