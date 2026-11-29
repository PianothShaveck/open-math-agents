module

public import WaveFourFinite
public import WaveFourAnalytic

@[expose] public section

namespace Erdos142WaveFour

open Real

noncomputable def fourthRoot (x : ℝ) : ℝ := exp (log x / 4)

lemma fourthRoot_pow {x : ℝ} (hx : 0 < x) : fourthRoot x ^ (4 : ℕ) = x := by
  unfold fourthRoot
  rw [pow_succ, pow_succ, pow_two, ← exp_add, ← exp_add, ← exp_add,
    show log x/4+log x/4+log x/4+log x/4 = log x by ring, exp_log hx]

lemma fourthRoot_mul {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    fourthRoot (x*y) = fourthRoot x*fourthRoot y := by
  rw [fourthRoot, log_mul hx.ne' hy.ne', add_div, exp_add]
  rfl

noncomputable def A : ℝ := log (3/2)
noncomputable def B : ℝ := log (6144/1711)
noncomputable def C : ℝ := log 16

noncomputable def exponentRoot (N : ℕ) : ℝ :=
  fourthRoot (8*A*B*C*log (2*(N : ℝ)))

noncomputable def leadingConstant : ℝ := 4*fourthRoot (8*A*B*C)

noncomputable def radixLoss : ℝ := (2 : ℝ)^14*33^4*17^2

/-- Explicit Rankin bound with fourth-root logarithmic exponent. -/
noncomputable def explicitBound (N : ℕ) : ℝ :=
  let z := exponentRoot N
  (N : ℝ)*(2/3)*(1711/6144)*(1/16)*exp (-4*z) /
    ((1617*(z/A+1))*(400000017*(z/B+1))*(145*(z/C+1))*radixLoss)

private lemma hA : 0 < A := log_pos (by norm_num)
private lemma hB : 0 < B := log_pos (by norm_num)
private lemma hC : 0 < C := log_pos (by norm_num)

theorem exponentRoot_eq (N : ℕ) (hN : 1 ≤ N) :
    4*exponentRoot N = leadingConstant*fourthRoot (log (2*(N : ℝ))) := by
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hL : 0 < log (2*(N : ℝ)) := log_pos (by linarith)
  unfold exponentRoot leadingConstant
  rw [fourthRoot_mul (by positivity [hA, hB, hC]) hL]
  ring

private lemma balance {a b c L z d₁ d₂ d₃ : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hz : 0 < z)
    (hd₁ : 0 < d₁) (hd₂ : 0 < d₂) (hd₃ : 0 < d₃)
    (h₁ : z ≤ a*d₁) (h₂ : z ≤ b*d₂) (h₃ : z ≤ c*d₃)
    (hz₄ : z^4 = 8*a*b*c*L) :
    8*(L/d₁/d₂/d₃) ≤ z := by
  rw [div_div, div_div, ← mul_div_assoc]
  apply (div_le_iff₀ (by positivity : 0 < d₁*(d₂*d₃))).mpr
  apply (mul_le_mul_iff_right₀ (by positivity : 0 < a*b*c)).mp
  have h₁₂ := mul_le_mul h₁ h₂ hz.le (by positivity)
  have h₁₂₃ := mul_le_mul h₁₂ h₃ hz.le (by positivity)
  calc
    _ = z^4 := by rw [hz₄]; ring
    _ = z*(z*z*z) := by ring
    _ ≤ z*((a*d₁)*(b*d₂)*(c*d₃)) := mul_le_mul_of_nonneg_left h₁₂₃ hz.le
    _ = _ := by ring

private lemma radix_square {m₁ m₂ m₃ d₁ d₂ d₃ : ℕ} {L z : ℝ}
    (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hm₃ : 0 < m₃)
    (hd₂ : (1 : ℝ) ≤ d₂) (hd₃ : (1 : ℝ) ≤ d₃)
    (h₁ : log (m₁ : ℝ) ≤ log 2 + L/(d₁ : ℝ))
    (h₂ : log (m₂ : ℝ) ≤ log 2 + log ((32*m₁^2+1 : ℕ) : ℝ)/(d₂ : ℝ))
    (h₃ : log (m₃ : ℝ) ≤ log 2 + log ((16*m₂^2+1 : ℕ) : ℝ)/(d₃ : ℝ))
    (hcross : 8*(L/(d₁ : ℝ)/(d₂ : ℝ)/(d₃ : ℝ)) ≤ z) :
    (m₃ : ℝ)^2 ≤ radixLoss*exp z := by
  have hlog2 : 0 ≤ log (2 : ℝ) := log_nonneg (by norm_num)
  have hlog33 : 0 ≤ log (33 : ℝ) := log_nonneg (by norm_num)
  have hlog17 : 0 ≤ log (17 : ℝ) := log_nonneg (by norm_num)
  have H₂ := log_capacity 32 m₁ hm₁
  have H₃ := log_capacity 16 m₂ hm₂
  norm_num only [Nat.cast_ofNat, show (32+1 : ℝ) = 33 by norm_num,
    show (16+1 : ℝ) = 17 by norm_num] at H₂ H₃
  have hx₂ : log (m₂ : ℝ) ≤ (3*log 2+log 33)+2*(L/(d₁ : ℝ)/(d₂ : ℝ)) := by
    have H := log_radix_next hd₂ h₁ (p := log 33) (by positivity)
    have H' := div_le_div_of_nonneg_right H₂ (zero_le_one.trans hd₂)
    linarith
  have hx₃ : log (m₃ : ℝ) ≤ (7*log 2+2*log 33+log 17)+
      4*(L/(d₁ : ℝ)/(d₂ : ℝ)/(d₃ : ℝ)) := by
    have H := log_radix_next hd₃ hx₂ (p := log 17) (by positivity)
    rw [mul_div_assoc] at H
    have H' := div_le_div_of_nonneg_right H₃ (zero_le_one.trans hd₃)
    linarith
  have hp : 0 < radixLoss := by unfold radixLoss; positivity
  have hlog : log radixLoss = 14*log 2+4*log 33+2*log 17 := by
    unfold radixLoss
    rw [log_mul (by positivity) (by positivity), log_mul (by positivity) (by positivity)]
    rw [log_pow, log_pow, log_pow]
    norm_num only [Nat.cast_ofNat]
  apply (log_le_log_iff (by positivity) (mul_pos hp (exp_pos _))).mp
  rw [log_pow, log_mul hp.ne' (exp_pos _).ne', log_exp, hlog]
  norm_num only [Nat.cast_ofNat]
  linarith

/-- Three successive radix selections give a fourth-root logarithmic lower bound. -/
theorem erdos_142_at_least_nine_explicit (k N : ℕ) (hk : 9 ≤ k) (hN : 1 ≤ N) :
    explicitBound N ≤ (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  let L := log (2*(N : ℝ))
  let z := exponentRoot N
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hL : 0 < L := log_pos (by linarith)
  have hz : 0 < z := exp_pos _
  have hz₄ : z^4 = 8*A*B*C*L := fourthRoot_pow (by positivity [hA, hB, hC])
  let d₁ := ⌈z/A⌉₊
  let d₂ := ⌈z/B⌉₊
  let d₃ := ⌈z/C⌉₊
  obtain ⟨hd₁,hd₁r,h₁l,h₁u⟩ := ceil_dimension z A hz hA
  obtain ⟨hd₂,hd₂r,h₂l,h₂u⟩ := ceil_dimension z B hz hB
  obtain ⟨hd₃,hd₃r,h₃l,h₃u⟩ := ceil_dimension z C hz hC
  change 0 < d₁ at hd₁
  change 0 < d₂ at hd₂
  change 0 < d₃ at hd₃
  have hcross := balance hA hB hC hz
    (zero_lt_one.trans_le hd₁r) (zero_lt_one.trans_le hd₂r) (zero_lt_one.trans_le hd₃r)
    h₁l h₂l h₃l hz₄
  obtain ⟨m₁,hm₁,hcap₁,hm₁u⟩ := radixCeilLog (2*N) d₁ (by omega) hd₁
  obtain ⟨m₂,hm₂,hcap₂,hm₂u⟩ := radixCeilLog (32*m₁^2+1) d₂ (by omega) hd₂
  obtain ⟨m₃,hm₃,hcap₃,hm₃u⟩ := radixCeilLog (16*m₂^2+1) d₃ (by omega) hd₃
  have hm₁u' : log (m₁ : ℝ) ≤ log 2 + L/(d₁ : ℝ) := by
    simpa only [L, Nat.cast_mul, Nat.cast_ofNat] using hm₁u
  have hm₃sq := radix_square hm₁ hm₂ hm₃ hd₂r hd₃r hm₁u' hm₂u hm₃u hcross
  have hm₃r : (1 : ℝ) ≤ m₃ := by exact_mod_cast hm₃
  have hm₃one : (1 : ℝ) ≤ (m₃ : ℝ)^2 := by nlinarith
  have g₁ : (2/3 : ℝ)*exp (-z) ≤ (2/3 : ℝ)^d₁ :=
    density_ceil (2/3) A z (by norm_num) hA (by unfold A; norm_num) hz
  have g₂ : (1711/6144 : ℝ)*exp (-z) ≤ (1711/6144 : ℝ)^d₂ :=
    density_ceil (1711/6144) B z (by norm_num) hB (by unfold B; norm_num) hz
  have g₃ : (1/16 : ℝ)*exp (-z) ≤ (1/16 : ℝ)^d₃ :=
    density_ceil (1/16) C z (by norm_num) hC (by unfold C; norm_num) hz
  let D₁ := 1617*(z/A+1)
  let D₂ := 400000017*(z/B+1)
  let D₃ := 145*(z/C+1)
  have hD₁ : 1600*(d₁ : ℝ)+17 ≤ D₁ := by
    change (d₁ : ℝ) ≤ z/A+1 at h₁u
    dsimp [D₁]
    linarith [div_pos hz hA]
  have hD₂ : (quadraticScale : ℝ)*(d₂ : ℝ)+17 ≤ D₂ := by
    change (d₂ : ℝ) ≤ z/B+1 at h₂u
    norm_num [D₂, quadraticScale]
    linarith [div_pos hz hB]
  have hradix : 0 < radixLoss := by unfold radixLoss; positivity
  have hD₃ : 128*(m₃ : ℝ)^2*d₃+17 ≤ D₃*radixLoss*exp z := by
    change (d₃ : ℝ) ≤ z/C+1 at h₃u
    calc
      _ ≤ 145*(m₃ : ℝ)^2*d₃ := by
        have h := one_le_mul_of_one_le_of_one_le hm₃one hd₃r
        linarith [show (145 : ℝ)*(m₃ : ℝ)^2*d₃ =
          128*(m₃ : ℝ)^2*d₃+17*((m₃ : ℝ)^2*d₃) by ring]
      _ ≤ 145*(radixLoss*exp z)*(z/C+1) := by gcongr
      _ = _ := by dsimp [D₃]; ring
  have hDs : 0 < D₁ ∧ 0 < D₂ ∧ 0 < D₃ := by
    dsimp [D₁,D₂,D₃]
    exact ⟨by positivity [hA], by positivity [hB], by positivity [hC]⟩
  have hden : (1600*(d₁ : ℝ)+17)*((quadraticScale : ℝ)*d₂+17)*
      (128*(m₃ : ℝ)^2*d₃+17) ≤ D₁*D₂*D₃*radixLoss*exp z := by
    calc
      _ ≤ D₁*D₂*(D₃*radixLoss*exp z) :=
        mul_le_mul (mul_le_mul hD₁ hD₂ (by positivity) hDs.1.le) hD₃ (by positivity)
          (mul_nonneg hDs.1.le hDs.2.1.le)
      _ = _ := by ring
  have hnum : (N : ℝ)*((2/3)*exp (-z))*((1711/6144)*exp (-z))*((1/16)*exp (-z)) ≤
      (N : ℝ)*(2/3)^d₁*(1711/6144)^d₂*(1/16)^d₃ := by
    gcongr
  have hcancel : exp (-4*z)*exp z = exp (-z)*exp (-z)*exp (-z) := by
    rw [← exp_add, ← exp_add, ← exp_add]
    congr 1
    ring
  have hpos : 0 < D₁*D₂*D₃*radixLoss := by
    have hp : 0 < radixLoss := by unfold radixLoss; positivity
    exact mul_pos (mul_pos (mul_pos hDs.1 hDs.2.1) hDs.2.2) hp
  change (N : ℝ)*(2/3)*(1711/6144)*(1/16)*exp (-4*z)/(D₁*D₂*D₃*radixLoss) ≤ _
  calc
    _ = (N : ℝ)*((2/3)*exp (-z))*((1711/6144)*exp (-z))*((1/16)*exp (-z)) /
        (D₁*D₂*D₃*radixLoss*exp z) := by
      apply (div_eq_div_iff hpos.ne' (mul_pos hpos (exp_pos _)).ne').mpr
      calc
        _ = (N : ℝ)*(2/3)*(1711/6144)*(1/16)*(D₁*D₂*D₃*radixLoss)*
          (exp (-4*z)*exp z) := by ring
        _ = _ := by rw [hcancel]; ring
    _ ≤ _ := (div_le_div₀ (by positivity) hnum (by positivity) hden).trans
      (three_stage_finite hk N m₁ d₁ m₂ d₂ m₃ d₃ hm₁ hm₂ hm₃ hcap₁ (by omega) (by omega))

theorem erdos_142_nine_explicit (N : ℕ) (hN : 1 ≤ N) :
    explicitBound N ≤ (Set.IsAPOfLengthFree.maxCard 9 N : ℝ) :=
  erdos_142_at_least_nine_explicit 9 N le_rfl hN

theorem erdos_142_ten_explicit (N : ℕ) (hN : 1 ≤ N) :
    explicitBound N ≤ (Set.IsAPOfLengthFree.maxCard 10 N : ℝ) :=
  erdos_142_at_least_nine_explicit 10 N (by decide) hN

end Erdos142WaveFour
