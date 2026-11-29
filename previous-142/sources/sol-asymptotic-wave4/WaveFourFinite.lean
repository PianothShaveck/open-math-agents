module

public import WaveFourQuadratic
public import AffineNine

@[expose] public section

namespace Erdos142WaveFour

open Erdos142WaveThree Finset

theorem three_stage_finite {k : ℕ} (hk : 9 ≤ k)
    (N m₁ d₁ m₂ d₂ m₃ d₃ : ℕ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hm₃ : 0 < m₃)
    (h₁ : 2*N ≤ m₁^d₁) (h₂ : 32*m₁^2 < m₂^d₂) (h₃ : 16*m₂^2 < m₃^d₃) :
    (N : ℝ)*(2/3)^d₁*(1711/6144)^d₂*(1/16)^d₃ /
      ((1600*(d₁ : ℝ)+17)*((quadraticScale : ℝ)*d₂+17)*
        (128*(m₃ : ℝ)^2*d₃+17)) ≤ (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  obtain ⟨U,hU,hUfree,hUc⟩ := interval_finite 4 k (m₂^2) m₃ d₃ (by decide) (by omega) hm₃ h₃
  norm_num at hUc
  obtain ⟨V,hV,hVfree,hVc⟩ := quadratic_finite hk (m₁^2) m₂ d₂ hm₂ h₂ U hU hUfree
  have hf := outer_finite (affineNine k (by omega)) N m₁ d₁ hm₁ h₁ V hV
    (degreeFree_two hVfree (by omega))
  change (N : ℝ)*gridNine.density^d₁*V.card / _ ≤ _ at hf
  rw [gridNine_density] at hf
  let X : ℝ := (1600*(d₁ : ℝ)+17)
  let Y : ℝ := ((quadraticScale : ℝ)*d₂+17)
  let Z : ℝ := 128*(m₃ : ℝ)^2*d₃+17
  have hX : 0 < X := by dsimp [X]; positivity
  have hY : 0 < Y := by dsimp [Y]; positivity
  have hZ : 0 < Z := by dsimp [Z]; positivity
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
  have hv : (m₁ : ℝ)^2*(1711/6144)^d₂*((m₂ : ℝ)^2*(1/16)^d₃/Z)/(Y*(m₂ : ℝ)^2)
      ≤ (V.card : ℝ) := by
    refine (div_le_div₀ (by positivity) ?_ (by positivity) hDy).trans hVc
    push_cast
    exact mul_le_mul_of_nonneg_left hUc (by positivity)
  change _ / (X*Y*Z) ≤ _
  calc
    _ = (N : ℝ)*(2/3)^d₁*
        ((m₁ : ℝ)^2*(1711/6144)^d₂*((m₂ : ℝ)^2*(1/16)^d₃/Z)/(Y*(m₂ : ℝ)^2)) /
          (X*(m₁ : ℝ)^2) := by
      field_simp [hX.ne', hY.ne', hZ.ne']
    _ ≤ _ := (div_le_div₀ (by positivity)
      (mul_le_mul_of_nonneg_left hv (by positivity)) (by positivity) hDx).trans hf

end Erdos142WaveFour
