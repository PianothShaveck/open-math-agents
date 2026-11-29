module

public import FormalConjecturesForMathlib.Combinatorics.AP.Basic
public import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.NormNum

@[expose] public section

namespace Erdos142Wave4AutoBounds_000096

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

theorem lower_8_159_121_96 : 121 ≤ Set.IsAPOfLengthFree.maxCard 8 159 := by
  apply bound_of_certificate 8 159 1449993750420042295362525075739879773266554646398
  all_goals decide +kernel

theorem lower_5_269_145_97 : 145 ≤ Set.IsAPOfLengthFree.maxCard 5 269 := by
  apply bound_of_certificate 5 269 1835937882045715627367378977530035277025293157761133823231303908477119430711540702
  all_goals decide +kernel

theorem lower_6_250_149_98 : 149 ≤ Set.IsAPOfLengthFree.maxCard 6 250 := by
  apply bound_of_certificate 6 250 3049462910935236898939107650662102574272106468965498840360586134043913549758
  all_goals decide +kernel

theorem lower_8_160_122_99 : 122 ≤ Set.IsAPOfLengthFree.maxCard 8 160 := by
  apply bound_of_certificate 8 160 2911495387750945213566209908456162792922487189374
  all_goals decide +kernel

theorem lower_4_245_87_100 : 87 ≤ Set.IsAPOfLengthFree.maxCard 4 245 := by
  apply bound_of_certificate 4 245 78371228130542032769991672566977247534217443030078087773653244754859049654
  all_goals decide +kernel

theorem lower_6_251_150_101 : 150 ≤ Set.IsAPOfLengthFree.maxCard 6 251 := by
  apply bound_of_certificate 6 251 6667965699601368005925700932183599694686793489766766466593635634291198851006
  all_goals decide +kernel

theorem lower_8_161_123_102 : 123 ≤ Set.IsAPOfLengthFree.maxCard 8 161 := by
  apply bound_of_certificate 8 161 5822366707897784435130417210247924703677941276414
  all_goals decide +kernel

end Erdos142Wave4AutoBounds_000096

#print axioms Erdos142Wave4AutoBounds_000096.lower_8_159_121_96
#print axioms Erdos142Wave4AutoBounds_000096.lower_5_269_145_97
#print axioms Erdos142Wave4AutoBounds_000096.lower_6_250_149_98
#print axioms Erdos142Wave4AutoBounds_000096.lower_8_160_122_99
#print axioms Erdos142Wave4AutoBounds_000096.lower_4_245_87_100
#print axioms Erdos142Wave4AutoBounds_000096.lower_6_251_150_101
#print axioms Erdos142Wave4AutoBounds_000096.lower_8_161_123_102
