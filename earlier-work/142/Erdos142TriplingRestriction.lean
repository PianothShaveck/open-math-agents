import OMAReductions.R_Erdos142_erdos_142_variants_lower_R1_H2_R3_H1_R1_H1_R3_H1_R1_H1_R1
import Mathlib

open Finset Real

namespace Erdos142TriplingRestriction

def FourFree (D : Finset ℕ) : Prop :=
  ∀ a h : ℕ, 0 < h → a ∈ D → a + h ∈ D → a + 2 * h ∈ D → a + 3 * h ∉ D

def TriplingFree (D : Finset ℕ) : Prop :=
  ∀ d ∈ D, 0 < d → 3 * d ∉ D

def RestrictedBound : Prop :=
  ∃ C c ε : ℝ, 0 < C ∧ 0 < c ∧ 0 < ε ∧ ∀ N : ℕ, 2 ≤ N →
    ∀ D : Finset ℕ, D ⊆ Icc 0 N → FourFree D → TriplingFree D →
      (D.card : ℝ) ≤ C * N * exp (-c * log (N : ℝ) ^ ε)

def UnrestrictedBound : Prop :=
  ∃ C c ε : ℝ, 0 < C ∧ 0 < c ∧ 0 < ε ∧ ∀ N : ℕ, 2 ≤ N →
    ∀ D : Finset ℕ, D ⊆ Icc 0 N → FourFree D →
      (D.card : ℝ) ≤ C * N * exp (-c * log (N : ℝ) ^ ε)

theorem translate_upper {N : ℕ} {A : Finset ℕ}
    (_hN : 0 < N) (hA : A ⊆ Icc 0 N) (hfree : FourFree A) :
    ∃ D : Finset ℕ, D ⊆ Icc 0 (2 * N) ∧ D.card = A.card ∧
      FourFree D ∧ TriplingFree D := by
  let D := A.image (fun x => N + x)
  have bounds {d : ℕ} (hd : d ∈ D) : N ≤ d ∧ d ≤ 2 * N := by
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hd
    have hxN := (mem_Icc.mp (hA hx)).2
    omega
  have untranslate {x : ℕ} (hx : N + x ∈ D) : x ∈ A := by
    obtain ⟨y, hy, he⟩ := mem_image.mp hx
    exact Nat.add_left_cancel he ▸ hy
  refine ⟨D, fun d hd => mem_Icc.mpr ⟨Nat.zero_le _, (bounds hd).2⟩, ?_, ?_, ?_⟩
  · exact card_image_of_injective A (fun _ _ h => Nat.add_left_cancel h)
  · intro a h hh ha h₁ h₂ h₃
    obtain ⟨b, hb, rfl⟩ := mem_image.mp ha
    exact hfree b h hh hb (untranslate (by simpa only [Nat.add_assoc] using h₁))
      (untranslate (by simpa only [Nat.add_assoc] using h₂))
      (untranslate (by simpa only [Nat.add_assoc] using h₃))
  · intro d hd _ h3d
    have hlo := (bounds hd).1
    have hhi := (bounds h3d).2
    omega

theorem restricted_iff_unrestricted : RestrictedBound ↔ UnrestrictedBound := by
  constructor
  · rintro ⟨C, c, ε, hC, hc, hε, H⟩
    refine ⟨2 * C, c, ε, by positivity, hc, hε, ?_⟩
    intro N hN A hA hfree
    obtain ⟨D, hD, hcard, hDf, hDt⟩ := translate_upper (by omega) hA hfree
    have hbound := H (2 * N) (by omega) D hD hDf hDt
    rw [hcard, Nat.cast_mul, Nat.cast_ofNat] at hbound
    have hNpos : 0 < (N : ℝ) := by exact_mod_cast (show 0 < N by omega)
    have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast (show 1 ≤ N by omega)
    have hlog : log (N : ℝ) ≤ log (2 * (N : ℝ)) :=
      log_le_log hNpos (by linarith)
    have hpow := Real.rpow_le_rpow (log_nonneg hN1) hlog hε.le
    have hexp : exp (-c * log (2 * (N : ℝ)) ^ ε) ≤ exp (-c * log (N : ℝ) ^ ε) :=
      Real.exp_le_exp.mpr (mul_le_mul_of_nonpos_left hpow (neg_nonpos.mpr hc.le))
    calc
      (A.card : ℝ) ≤ C * (2 * (N : ℝ)) * exp (-c * log (2 * (N : ℝ)) ^ ε) := hbound
      _ ≤ C * (2 * (N : ℝ)) * exp (-c * log (N : ℝ) ^ ε) :=
        mul_le_mul_of_nonneg_left hexp (by positivity)
      _ = 2 * C * (N : ℝ) * exp (-c * log (N : ℝ) ^ ε) := by ring
  · rintro ⟨C, c, ε, hC, hc, hε, H⟩
    exact ⟨C, c, ε, hC, hc, hε, fun N hN D hD hDf _ => H N hN D hD hDf⟩

end Erdos142TriplingRestriction

example : OMA.R_Erdos142_erdos_142_variants_lower_R1_H2_R3_H1_R1_H1_R3_H1_R1_H1_R1.H2 ↔ Erdos142TriplingRestriction.UnrestrictedBound :=
  Erdos142TriplingRestriction.restricted_iff_unrestricted
#print axioms Erdos142TriplingRestriction.restricted_iff_unrestricted

open Erdos142 Finset Real
open Erdos142TriplingRestriction

theorem checkedTriplingBoundImpliesR4 :
    OMA.R_Erdos142_erdos_142_variants_lower_R1_H2_R3_H1_R1_H1_R3_H1_R1_H1_R1.H2 →
      OMA.R_Erdos142_erdos_142_variants_lower_R1_H2_R3_H1_R1_H1_R3_H1_R1.H1 := by
  intro h
  obtain ⟨C, c, ε, hC, hc, hε, H⟩ := restricted_iff_unrestricted.mp h
  refine ⟨C, c, ε, hC, hc, hε, ?_⟩
  intro N hN
  let B : ℝ := C * N * exp (-c * log (N : ℝ) ^ ε)
  have hmax : r 4 N ≤ ⌊B⌋₊ := by
    apply csSup_le'
    rintro _ ⟨A, hsub, hA, rfl⟩
    apply Nat.le_floor
    refine H N hN A (fun x hx => mem_Icc.mpr ⟨Nat.zero_le _, (mem_Icc.mp (hsub hx)).2⟩) ?_
    intro a d hd h0 h1 h2 h3
    apply (OMA.R_Erdos142_erdos_142_variants_lower_R1_H2_R3_H1_R1_H1_R3_H1_R1.apFree_iff
      (by decide)).mp hA
    refine ⟨a, d, hd, ?_⟩
    intro i hi
    interval_cases i
    · simpa using h0
    · simpa using h1
    · simpa using h2
    · simpa using h3
  exact (by exact_mod_cast hmax : (r 4 N : ℝ) ≤ (⌊B⌋₊ : ℕ)).trans
    (Nat.floor_le (by dsimp [B]; positivity))

#print axioms checkedTriplingBoundImpliesR4
