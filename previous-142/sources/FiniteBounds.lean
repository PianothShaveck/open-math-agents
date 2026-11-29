import FormalConjectures.ErdosProblems.«142»

/-! Finite lower bounds for Erdős 142 / OEIS A003004.
   Bit x of a certificate denotes membership of x in the witness set.
   The finite-check approach follows the team note by @dhairyajangir. -/
namespace Erdos142Finite

open Finset

def points (N mask : ℕ) : Finset ℕ :=
  (Icc 1 N).filter fun x => mask.testBit x

theorem free_of_certificate (N mask : ℕ)
    (check : ∀ a : Fin (N + 1), ∀ d : Fin (N / 4 + 1), 0 < (d : ℕ) →
      ¬ ∀ i : Fin 5, mask.testBit ((a : ℕ) + (i : ℕ) * (d : ℕ)) = true) :
    ((points N mask : Finset ℕ) : Set ℕ).IsAPOfLengthFree 5 := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  rintro T sub ⟨a, d, cardT, shape⟩
  have mem (i : Fin 5) : a + (i : ℕ) * d ∈ S := by
    apply sub
    rw [shape]
    exact ⟨i, by exact_mod_cast i.isLt, by simp⟩
  have last := (mem_Icc.mp (inRange (mem 4))).2
  change a + 4 * d ≤ N at last
  have pos : d ≠ 0 := by
    rintro rfl
    have single : T = {a} := by
      rw [shape]
      ext x
      constructor
      · rintro ⟨i, _, rfl⟩
        simp
      · rintro rfl
        exact ⟨0, by decide, by simp⟩
    rw [single] at cardT
    norm_num at cardT
  exact False.elim <| (check ⟨a, by omega⟩ ⟨d, by omega⟩ (show 0 < d from Nat.pos_of_ne_zero pos))
    (fun i => (mem_filter.mp (mem i)).2)

theorem bound_of_certificate (N mask m : ℕ)
    (size : (points N mask).card = m)
    (check : ∀ a : Fin (N + 1), ∀ d : Fin (N / 4 + 1), 0 < (d : ℕ) →
      ¬ ∀ i : Fin 5, mask.testBit ((a : ℕ) + (i : ℕ) * (d : ℕ)) = true) :
    m ≤ Erdos142.r 5 N := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  have free := free_of_certificate N mask check
  rw [← size]
  apply le_csSup
  · refine ⟨N, ?_⟩
    rintro _ ⟨A, hA, _, rfl⟩
    exact (card_le_card hA).trans (by simp)
  · exact ⟨S, inRange, free, rfl⟩

def mask117 : ℕ := 310867239024692653986195707213102574

theorem reflected_117 : ∀ i ∈ Icc 1 117,
    (i ∈ points 117 mask117 ↔ 118-i ∈ points 117 mask117) := by
  decide +kernel

theorem symmetric_witness_117 :
    ∃ S : Finset ℕ, S ⊆ Icc 1 117 ∧ (S : Set ℕ).IsAPOfLengthFree 5 ∧
      S.card = 68 ∧ ∀ i ∈ Icc 1 117, (i ∈ S ↔ 118-i ∈ S) := by
  refine ⟨points 117 mask117, filter_subset _ _, free_of_certificate _ _ ?_, ?_, reflected_117⟩
  · decide +kernel
  · decide +kernel

theorem lower_117 : 68 ≤ Erdos142.r 5 117 := by
  apply bound_of_certificate 117 mask117
  · decide +kernel
  · decide +kernel

theorem lower_118 : 69 ≤ Erdos142.r 5 118 := by
  apply bound_of_certificate 118 632781369084264153640320061850790878
  · decide +kernel
  · decide +kernel

theorem lower_120 : 70 ≤ Erdos142.r 5 120 := by
  apply bound_of_certificate 120 2530501633786170152883725610018438010
  · decide +kernel
  · decide +kernel

end Erdos142Finite

#print axioms Erdos142Finite.lower_118
#print axioms Erdos142Finite.lower_120

#print axioms Erdos142Finite.reflected_117
#print axioms Erdos142Finite.lower_117

#print axioms Erdos142Finite.symmetric_witness_117
