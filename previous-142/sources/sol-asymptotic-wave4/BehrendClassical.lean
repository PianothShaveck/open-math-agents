module

public import WaveThreeOuter
public import Mathlib.Combinatorics.Additive.AP.Three.Behrend

@[expose] public section

namespace Erdos142WaveFour

open Erdos142WaveThree Finset Real

private lemma free_of_threeAPFree {A : Set ℕ} (hA : ThreeAPFree A) {k : ℕ} (hk : 3 ≤ k) :
    A.IsAPOfLengthFree k := by
  intro T hsub hT
  exfalso
  obtain ⟨a, d, hcard, hT⟩ := hT
  have term (i : ℕ) (hi : i < 3) : a + i*d ∈ A := by
    apply hsub
    rw [hT]
    exact ⟨i, by exact_mod_cast (hi.trans_le hk), by simp⟩
  have h₀ : a ∈ A := by simpa using term 0 (by decide)
  have h₁ : a+d ∈ A := by simpa using term 1 (by decide)
  have h₂ : a+2*d ∈ A := term 2 (by decide)
  have he := hA h₀ h₁ h₂ (by omega)
  have hd : d = 0 := by omega
  have hs : T = {a} := by
    rw [hT, hd]
    ext x
    constructor
    · rintro ⟨i, _, rfl⟩
      simp
    · intro hx
      exact ⟨0, by exact_mod_cast (show 0 < k by omega), by simpa using hx.symm⟩
  rw [hs] at hcard
  simp at hcard
  have hlen : (1 : ℕ∞) < (k : ℕ∞) := by exact_mod_cast (show 1 < k by omega)
  exact hlen.ne hcard

private lemma roth_le_maxCard (k N : ℕ) (hk : 3 ≤ k) :
    rothNumberNat N ≤ Set.IsAPOfLengthFree.maxCard k N := by
  have heq : addRothNumber (Icc 1 N) = rothNumberNat N := by
    rw [← Finset.Ico_add_one_right_eq_Icc, addRothNumber_Ico]
    simp
  rw [← heq]
  obtain ⟨U,hU,hc,hfree⟩ := addRothNumber_spec (Icc 1 N)
  rw [← hc]
  exact le_maxCard U hU (free_of_threeAPFree hfree hk)

theorem erdos_142_three_behrend_classical (N : ℕ) :
    (N : ℝ)*exp (-4*sqrt (log N)) ≤ (Set.IsAPOfLengthFree.maxCard 3 N : ℝ) :=
  Behrend.roth_lower_bound.trans (by exact_mod_cast roth_le_maxCard 3 N le_rfl)

theorem erdos_142_four_behrend_classical (N : ℕ) :
    (N : ℝ)*exp (-4*sqrt (log N)) ≤ (Set.IsAPOfLengthFree.maxCard 4 N : ℝ) :=
  Behrend.roth_lower_bound.trans (by exact_mod_cast roth_le_maxCard 4 N (by decide))

end Erdos142WaveFour
