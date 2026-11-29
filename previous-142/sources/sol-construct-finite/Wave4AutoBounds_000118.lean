module

public import FormalConjecturesForMathlib.Combinatorics.AP.Basic
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.NormNum

@[expose] public section

namespace Erdos142Wave4AutoBounds_000118

open Finset

/-- A subset of `[1,N]` encoded by its membership bits. -/
def points (N mask : ℕ) : Finset ℕ :=
  (Icc 1 N).filter fun x => mask.testBit x

/-- The bit at `a` is set if `a, a+d, …, a+j*d` all belong to the mask. -/
def starts (mask d : ℕ) : ℕ → ℕ
  | 0 => mask
  | j + 1 => starts mask d j &&& (mask >>> ((j + 1) * d))

private theorem testBit_starts (mask d a j : ℕ)
    (all : ∀ i ≤ j, mask.testBit (a + i * d) = true) :
    (starts mask d j).testBit a = true := by
  induction j with
  | zero => simpa [starts] using all 0 (Nat.zero_le _)
  | succ j ih =>
    simp only [starts, Nat.testBit_and, Nat.testBit_shiftRight, Bool.and_eq_true]
    exact ⟨ih (fun i hi => all i (Nat.le_trans hi (Nat.le_succ _))),
      by simpa [Nat.add_comm] using all (j + 1) le_rfl⟩

/-- Check all possible nonzero differences, using one bit mask for all starts. -/
def valid (k N mask : ℕ) : Bool :=
  (List.range (N / (k - 1) + 1)).all fun d =>
    d == 0 || starts mask d (k - 1) == 0

private theorem free_of_certificate (k N mask : ℕ) (hk : 1 < k)
    (check : valid k N mask = true) : ((points N mask : Finset ℕ) : Set ℕ).IsAPOfLengthFree k := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  rintro T sub ⟨a, d, cardT, shape⟩
  have mem (i : ℕ) (hi : i < k) : a + i * d ∈ S := by
    apply sub
    rw [shape]
    exact ⟨i, by exact_mod_cast hi, by simp⟩
  have last := (mem_Icc.mp (inRange (mem (k - 1) (by omega)))).2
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
  have zero : starts mask d (k - 1) = 0 := by
    have h := List.all_eq_true.mp check d (List.mem_range.mpr (Nat.lt_succ_of_le step))
    simpa [pos] using h
  have bit := testBit_starts mask d a (k - 1) fun i hi => (mem_filter.mp (mem i (by omega))).2
  simp [zero] at bit

/-- `Set.IsAPOfLengthFree.maxCard` is the definition abbreviated by `Erdos142.r`. -/
theorem bound_of_certificate (k N mask m : ℕ) (hk : 1 < k)
    (size : (points N mask).card = m) (check : valid k N mask = true) :
    m ≤ Set.IsAPOfLengthFree.maxCard k N := by
  let S := points N mask
  have inRange : S ⊆ Icc 1 N := filter_subset _ _
  have free := free_of_certificate k N mask hk check
  rw [← size]
  apply le_csSup
  · refine ⟨N, ?_⟩
    rintro _ ⟨A, hA, _, rfl⟩
    exact (card_le_card hA).trans (by simp)
  · exact ⟨S, inRange, free, rfl⟩

theorem r_mono (k N M : ℕ) (h : N ≤ M) :
    Set.IsAPOfLengthFree.maxCard k N ≤ Set.IsAPOfLengthFree.maxCard k M := by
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

theorem lower_5_279_149_118 : 149 ≤ Set.IsAPOfLengthFree.maxCard 5 279 := by
  apply bound_of_certificate 5 279 1823088024343666719614362916624579010254281704769141934996805438038699886810594507742
  all_goals decide +kernel

theorem lower_8_170_129_119 : 129 ≤ Set.IsAPOfLengthFree.maxCard 8 170 := by
  apply bound_of_certificate 8 170 2804587297817100765811831924326597006011973477588734
  all_goals decide +kernel

theorem lower_6_261_155_120 : 155 ≤ Set.IsAPOfLengthFree.maxCard 6 261 := by
  apply bound_of_certificate 6 261 3933195802148482231945645670321263143658961335844740599595443918685552833918910
  all_goals decide +kernel

end Erdos142Wave4AutoBounds_000118

#print axioms Erdos142Wave4AutoBounds_000118.lower_5_279_149_118
#print axioms Erdos142Wave4AutoBounds_000118.lower_8_170_129_119
#print axioms Erdos142Wave4AutoBounds_000118.lower_6_261_155_120
