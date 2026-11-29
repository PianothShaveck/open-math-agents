import FormalConjectures.ErdosProblems.«142»

/-! Kernel-checked finite lower bounds for Erdős Problem 142. Bit x records
membership of x. The certificate argument follows the existing FiniteBounds.lean. -/

namespace Erdos142NewFinite

open Finset

def points (N mask : ℕ) : Finset ℕ :=
  (Icc 1 N).filter fun x => mask.testBit x

def valid (k N mask : ℕ) : Prop :=
  ∀ a : Fin (N + 1), ∀ d : Fin (N / (k - 1) + 1), 0 < (d : ℕ) →
    ¬ ∀ i : Fin k, mask.testBit ((a : ℕ) + (i : ℕ) * (d : ℕ)) = true

instance (k N mask : ℕ) : Decidable (valid k N mask) :=
  inferInstanceAs (Decidable (∀ a : Fin (N + 1), ∀ d : Fin (N / (k - 1) + 1),
    0 < (d : ℕ) → ¬ ∀ i : Fin k,
    mask.testBit ((a : ℕ) + (i : ℕ) * (d : ℕ)) = true))

theorem free_of_certificate (k N mask : ℕ) (hk : 1 < k)
    (check : valid k N mask) : ((points N mask : Finset ℕ) : Set ℕ).IsAPOfLengthFree k := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  rintro T sub ⟨a, d, cardT, shape⟩
  have mem (i : Fin k) : a + (i : ℕ) * d ∈ S := by
    apply sub
    rw [shape]
    exact ⟨i, by exact_mod_cast i.isLt, by simp⟩
  let iLast : Fin k := ⟨k - 1, by omega⟩
  have last := (mem_Icc.mp (inRange (mem iLast))).2
  change a + (k - 1) * d ≤ N at last
  have pos : d ≠ 0 := by
    rintro rfl
    have single : T = {a} := by
      rw [shape]
      ext x
      constructor
      · rintro ⟨i, _, rfl⟩
        simp
      · rintro rfl
        exact ⟨0, by exact_mod_cast (show 0 < k by omega), by simp⟩
    rw [single] at cardT
    have hcard : (1 : ℕ) = k := by
      exact_mod_cast (show ((1 : ℕ) : ℕ∞) = (k : ℕ∞) by simpa using cardT)
    omega
  have step : d ≤ N / (k - 1) :=
    (Nat.le_div_iff_mul_le (by omega)).2 (by rw [Nat.mul_comm]; omega)
  exact False.elim <| (check ⟨a, by omega⟩ ⟨d, by omega⟩ (Nat.pos_of_ne_zero pos))
    (fun i => (mem_filter.mp (mem i)).2)

theorem bound_of_certificate (k N mask m : ℕ) (hk : 1 < k)
    (size : (points N mask).card = m) (check : valid k N mask) :
    m ≤ Erdos142.r k N := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  have free := free_of_certificate k N mask hk check
  rw [← size]
  apply le_csSup
  · refine ⟨N, ?_⟩
    rintro _ ⟨A, hA, _, rfl⟩
    exact (card_le_card hA).trans (by simp)
  · exact ⟨S, inRange, free, rfl⟩

theorem r_mono (k N M : ℕ) (h : N ≤ M) : Erdos142.r k N ≤ Erdos142.r k M := by
  apply csSup_le_csSup
  · refine ⟨M, ?_⟩
    rintro _ ⟨A, hA, _, rfl⟩
    exact (card_le_card hA).trans (by simp)
  · refine ⟨0, ∅, empty_subset _, ?_, by simp⟩
    intro T hT hAP
    by_contra! hlarge
    have hempty : T = ∅ := Set.subset_empty_iff.mp (by simpa using hT)
    subst T
    exact Set.not_isAPOfLength_empty (lt_trans (by norm_num) hlarge) hAP
  · rintro _ ⟨A, hA, hfree, rfl⟩
    refine ⟨A, hA.trans ?_, hfree, rfl⟩
    intro x hx
    exact mem_Icc.mpr ⟨(mem_Icc.mp hx).1, (mem_Icc.mp hx).2.trans h⟩

theorem control_positive : 4 ≤ Erdos142.r 5 5 := by
  apply bound_of_certificate 5 5 30
  all_goals decide +kernel

theorem control_negative : ¬ valid 5 5 62 := by decide +kernel

end Erdos142NewFinite
#print axioms Erdos142NewFinite.control_positive
#print axioms Erdos142NewFinite.control_negative
