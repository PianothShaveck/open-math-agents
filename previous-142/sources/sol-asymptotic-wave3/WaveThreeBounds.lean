module

public import WaveThreeExplicit
public import WaveThreeNarrow
public import WaveThreeSheets

@[expose] public section

namespace Erdos142WaveThree

noncomputable def C (ρ₁ ρ₂ : ℝ) : ℝ :=
  3*cubeRoot (4*Real.log ρ₁⁻¹*Real.log ρ₂⁻¹)

/-- The exponent in the explicit inequality is exactly C times the cube root
of the logarithm of the ambient size with a factor of two inside the log. -/
theorem exponentRoot_eq (ρ₁ ρ₂ : ℝ) (N : ℕ)
    (h₁ : 0 < ρ₁ ∧ ρ₁ < 1) (h₂ : 0 < ρ₂ ∧ ρ₂ < 1) (hN : 0 < N) :
    3*exponentRoot ρ₁ ρ₂ N = C ρ₁ ρ₂ * cubeRoot (Real.log (2*(N : ℝ))) := by
  have hA := Real.log_pos ((one_lt_inv₀ h₁.1).2 h₁.2)
  have hB := Real.log_pos ((one_lt_inv₀ h₂.1).2 h₂.2)
  have hN' : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hL : 0 < Real.log (2*(N : ℝ)) := Real.log_pos (by linarith)
  unfold exponentRoot C
  rw [cubeRoot_mul (by positivity) hL]
  ring

theorem erdos_142_five_explicit (N : ℕ) (hN : 0 < N) :
    explicitBound (3/5) (1/4) 1 N ≤ (Set.IsAPOfLengthFree.maxCard 5 N : ℝ) := by
  have h₁ : (affineNarrow 5 (by decide)).B.density = 3/5 := gridNarrow_density
  have h₂ : (terminalQuarter 5 (by decide)).B.density = 1/4 := grid5_density
  have h := two_stage_explicit (affineNarrow 5 (by decide)) (terminalQuarter 5 (by decide)) N hN
    (by rw [h₁]; norm_num) (by rw [h₂]; norm_num)
  rw [h₁,h₂] at h
  exact h

theorem erdos_142_six_explicit (N : ℕ) (hN : 0 < N) :
    explicitBound (3/5) (1/4) 1 N ≤ (Set.IsAPOfLengthFree.maxCard 6 N : ℝ) := by
  have h₁ : (affineNarrow 6 (by decide)).B.density = 3/5 := gridNarrow_density
  have h₂ : (terminalQuarter 6 (by decide)).B.density = 1/4 := grid5_density
  have h := two_stage_explicit (affineNarrow 6 (by decide)) (terminalQuarter 6 (by decide)) N hN
    (by rw [h₁]; norm_num) (by rw [h₂]; norm_num)
  rw [h₁,h₂] at h
  exact h

theorem erdos_142_seven_explicit (N : ℕ) (hN : 0 < N) :
    explicitBound (9/14) (49/192) 4 N ≤ (Set.IsAPOfLengthFree.maxCard 7 N : ℝ) := by
  have h₁ : (affineWide 7 (by decide)).B.density = 9/14 := gridWide_density
  have h₂ : terminalSeven.B.density = 49/192 := grid7_density
  have h := two_stage_explicit (affineWide 7 (by decide)) terminalSeven N hN
    (by rw [h₁]; norm_num) (by rw [h₂]; norm_num)
  rw [h₁,h₂] at h
  exact h

theorem erdos_142_eight_baseline_explicit (N : ℕ) (hN : 0 < N) :
    explicitBound (9/14) (641/2304) 8 N ≤ (Set.IsAPOfLengthFree.maxCard 8 N : ℝ) := by
  have h₁ : (affineWide 8 (by decide)).B.density = 9/14 := gridWide_density
  have h₂ : terminalEight.B.density = 641/2304 := grid8_density
  have h := two_stage_explicit (affineWide 8 (by decide)) terminalEight N hN
    (by rw [h₁]; norm_num) (by rw [h₂]; norm_num)
  rw [h₁,h₂] at h
  exact h

theorem erdos_142_eight_explicit (N : ℕ) (hN : 0 < N) :
    explicitBound (9/14) (1711/6144) 8 N ≤ (Set.IsAPOfLengthFree.maxCard 8 N : ℝ) := by
  have h₁ : (affineWide 8 (by decide)).B.density = 9/14 := gridWide_density
  have h₂ : terminalEightRefined.B.density = 1711/6144 := grid8Refined_density
  have h := two_stage_explicit (affineWide 8 (by decide)) terminalEightRefined N hN
    (by rw [h₁]; norm_num) (by rw [h₂]; norm_num)
  rw [h₁,h₂] at h
  exact h

#print axioms exponentRoot_eq
#print axioms erdos_142_five_explicit
#print axioms erdos_142_six_explicit
#print axioms erdos_142_seven_explicit
#print axioms erdos_142_eight_baseline_explicit
#print axioms erdos_142_eight_explicit

end Erdos142WaveThree
