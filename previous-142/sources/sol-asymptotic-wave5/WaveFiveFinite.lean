module

public import WaveFiveQuadratic
public import WaveFiveInterval
public import AffineNine

@[expose] public section

namespace Erdos142WaveFive

open Erdos142WaveThree Erdos142WaveFour Finset

private theorem two_stage_prefix {k : ℕ} (hk : 9 ≤ k)
    (N m₁ d₁ m₂ d₂ : ℕ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂)
    (h₁ : 2*N ≤ m₁^d₁) (h₂ : 32*m₁^2 < m₂^d₂)
    (U : Finset ℕ) (hU : U ⊆ Icc 1 (m₂^2)) (hUfree : DegreeFree 4 k U) :
    (N : ℝ)*(2/3)^d₁*(1723/6144)^d₂*U.card /
      ((1600*(d₁ : ℝ)+17)*((quadraticScale : ℝ)*d₂+17)*(m₂ : ℝ)^2)
      ≤ (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  obtain ⟨V,hV,hVfree,hVc⟩ := quadratic_nine_finite hk (m₁^2) m₂ d₂ hm₂ h₂ U hU hUfree
  have hf := outer_finite (affineNine k hk) N m₁ d₁ hm₁ h₁ V hV
    (degreeFree_two hVfree (by omega))
  change (N : ℝ)*gridNine.density^d₁*V.card / _ ≤ _ at hf
  rw [gridNine_density] at hf
  let X : ℝ := 1600*(d₁ : ℝ)+17
  let Y : ℝ := (quadraticScale : ℝ)*d₂+17
  have hX : 0 < X := by dsimp [X]; positivity
  have hY : 0 < Y := by dsimp [Y]; positivity
  have hm₁R : (1 : ℝ) ≤ m₁ := by exact_mod_cast hm₁
  have hm₂R : (1 : ℝ) ≤ m₂ := by exact_mod_cast hm₂
  have hm₁sq : (1 : ℝ) ≤ (m₁ : ℝ)^2 := by nlinarith
  have hm₂sq : (1 : ℝ) ≤ (m₂ : ℝ)^2 := by nlinarith
  have hDx : 1600*(m₁ : ℝ)^2*d₁+16*(m₁ : ℝ)^2+1 ≤ X*(m₁ : ℝ)^2 := by
    dsimp [X]
    linarith only [hm₁sq, show (1600*(d₁ : ℝ)+17)*(m₁ : ℝ)^2 =
      1600*(m₁ : ℝ)^2*d₁+17*(m₁ : ℝ)^2 by ring]
  have hDy : (quadraticScale : ℝ)*(m₂ : ℝ)^2*d₂+16*(m₂ : ℝ)^2+1 ≤ Y*(m₂ : ℝ)^2 := by
    dsimp [Y]
    linarith only [hm₂sq, show ((quadraticScale : ℝ)*d₂+17)*(m₂ : ℝ)^2 =
      (quadraticScale : ℝ)*(m₂ : ℝ)^2*d₂+17*(m₂ : ℝ)^2 by ring]
  have hv : (m₁ : ℝ)^2*(1723/6144)^d₂*U.card/(Y*(m₂ : ℝ)^2) ≤ (V.card : ℝ) := by
    refine (div_le_div₀ (by positivity) ?_ (by positivity) hDy).trans hVc
    push_cast
    exact le_rfl
  change _ / (X*Y*(m₂ : ℝ)^2) ≤ _
  calc
    _ = (N : ℝ)*(2/3)^d₁*((m₁ : ℝ)^2*(1723/6144)^d₂*U.card/(Y*(m₂ : ℝ)^2)) /
          (X*(m₁ : ℝ)^2) := by field_simp [hX.ne', hY.ne']
    _ ≤ _ := (div_le_div₀ (by positivity)
      (mul_le_mul_of_nonneg_left hv (by positivity)) (by positivity) hDx).trans hf

theorem three_stage_nine_finite {k : ℕ} (hk : 9 ≤ k)
    (N m₁ d₁ m₂ d₂ m₃ d₃ : ℕ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hm₃ : 0 < m₃)
    (h₁ : 2*N ≤ m₁^d₁) (h₂ : 32*m₁^2 < m₂^d₂) (h₃ : 16*m₂^2 < m₃^d₃) :
    (N : ℝ)*(2/3)^d₁*(1723/6144)^d₂*(1/16)^d₃ /
      ((1600*(d₁ : ℝ)+17)*((quadraticScale : ℝ)*d₂+17)*
        (128*(m₃ : ℝ)^2*d₃+17)) ≤ (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  obtain ⟨U,hU,hUfree,hUc⟩ := interval_finite 4 k (m₂^2) m₃ d₃ (by decide) (by omega) hm₃ h₃
  norm_num at hUc
  have H := two_stage_prefix hk N m₁ d₁ m₂ d₂ hm₁ hm₂ h₁ h₂ U hU hUfree
  refine le_trans ?_ H
  calc
    _ = (N : ℝ)*(2/3)^d₁*(1723/6144)^d₂*
        ((m₂ : ℝ)^2*(1/16)^d₃/(128*(m₃ : ℝ)^2*d₃+17)) /
          ((1600*(d₁ : ℝ)+17)*((quadraticScale : ℝ)*d₂+17)*(m₂ : ℝ)^2) := by
      field_simp
    _ ≤ _ := by gcongr

theorem four_stage_finite {k : ℕ} (hk : 17 ≤ k)
    (N m₁ d₁ m₂ d₂ m₃ d₃ m₄ d₄ : ℕ)
    (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hm₃ : 0 < m₃) (hm₄ : 0 < m₄)
    (h₁ : 2*N ≤ m₁^d₁) (h₂ : 32*m₁^2 < m₂^d₂) (h₃ : 16*m₂^2 < m₃^d₃)
    (h₄ : 256*m₃^2 < m₄^d₄) :
    (N : ℝ)*(2/3)^d₁*(1723/6144)^d₂*(1/16)^d₃*(1/256)^d₄ /
      ((1600*(d₁ : ℝ)+17)*((quadraticScale : ℝ)*d₂+17)*
        (128*(d₃ : ℝ)+257)*(32768*(m₄ : ℝ)^2*d₄+17)) ≤
      (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  obtain ⟨U,hU,hUfree,hUc⟩ := interval_terminal 8 k (m₃^2) m₄ d₄ (by omega) hm₄ h₄
  norm_num at hUc
  obtain ⟨V,hV,hVfree,hVc⟩ := quartic_interval_finite hk (m₂^2) m₃ d₃ hm₃ h₃ U hU hUfree
  let X : ℝ := 1600*(d₁ : ℝ)+17
  let Y : ℝ := (quadraticScale : ℝ)*d₂+17
  let Z : ℝ := 128*(d₃ : ℝ)+257
  let W : ℝ := 32768*(m₄ : ℝ)^2*d₄+17
  have hm₃r : (1 : ℝ) ≤ m₃ := by exact_mod_cast hm₃
  have hm₃sq : (1 : ℝ) ≤ (m₃ : ℝ)^2 := by nlinarith
  have hDz : 128*(m₃ : ℝ)^2*d₃+256*(m₃ : ℝ)^2+1 ≤ Z*(m₃ : ℝ)^2 := by
    dsimp [Z]
    linarith only [hm₃sq, show (128*(d₃ : ℝ)+257)*(m₃ : ℝ)^2 =
      128*(m₃ : ℝ)^2*d₃+257*(m₃ : ℝ)^2 by ring]
  have hv : (m₂ : ℝ)^2*(1/16)^d₃*((m₃ : ℝ)^2*(1/256)^d₄/W)/(Z*(m₃ : ℝ)^2)
      ≤ (V.card : ℝ) := by
    refine (div_le_div₀ (by positivity) ?_ (by positivity) hDz).trans hVc
    push_cast
    exact mul_le_mul_of_nonneg_left hUc (by positivity)
  have H := two_stage_prefix (by omega : 9 ≤ k) N m₁ d₁ m₂ d₂ hm₁ hm₂ h₁ h₂ V hV hVfree
  change _ / (X*Y*Z*W) ≤ _
  calc
    _ = (N : ℝ)*(2/3)^d₁*(1723/6144)^d₂*
        ((m₂ : ℝ)^2*(1/16)^d₃*((m₃ : ℝ)^2*(1/256)^d₄/W)/(Z*(m₃ : ℝ)^2)) /
          (X*Y*(m₂ : ℝ)^2) := by
      have hW : 0 < W := by dsimp [W]; positivity
      have hZ : 0 < Z := by dsimp [Z]; positivity
      field_simp [hW.ne',hZ.ne']
    _ ≤ _ := (div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_left hv (by positivity))
      (by positivity) le_rfl).trans H

end Erdos142WaveFive
