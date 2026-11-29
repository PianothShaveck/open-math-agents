module

public import WaveFiveFinite
public import WaveFourBounds

@[expose] public section

namespace Erdos142WaveFive

open Real Erdos142WaveFour Finset

noncomputable def B : ℝ := log (6144/1723)

noncomputable def exponentRoot (N : ℕ) : ℝ :=
  fourthRoot (8*A*B*C*log (2*(N : ℝ)))

noncomputable def leadingConstant : ℝ := 4*fourthRoot (8*A*B*C)

/-- Explicit Rankin bound with fourth-root logarithmic exponent. -/
noncomputable def explicitBound (N : ℕ) : ℝ :=
  let z := exponentRoot N
  (N : ℝ)*(2/3)*(1723/6144)*(1/16)*exp (-4*z) /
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

private lemma radix_three_log {m₁ m₂ m₃ d₁ d₂ d₃ : ℕ} {L : ℝ}
    (hm₁ : 0 < m₁) (hm₂ : 0 < m₂)
    (hd₂ : (1 : ℝ) ≤ d₂) (hd₃ : (1 : ℝ) ≤ d₃)
    (h₁ : log (m₁ : ℝ) ≤ log 2 + L/(d₁ : ℝ))
    (h₂ : log (m₂ : ℝ) ≤ log 2 + log ((32*m₁^2+1 : ℕ) : ℝ)/(d₂ : ℝ))
    (h₃ : log (m₃ : ℝ) ≤ log 2 + log ((16*m₂^2+1 : ℕ) : ℝ)/(d₃ : ℝ)) :
    log (m₃ : ℝ) ≤ 7*log 2+2*log 33+log 17+4*(L/(d₁ : ℝ)/(d₂ : ℝ)/(d₃ : ℝ)) := by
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
  exact hx₃

private lemma radix_square {m₁ m₂ m₃ d₁ d₂ d₃ : ℕ} {L z : ℝ}
    (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hm₃ : 0 < m₃)
    (hd₂ : (1 : ℝ) ≤ d₂) (hd₃ : (1 : ℝ) ≤ d₃)
    (h₁ : log (m₁ : ℝ) ≤ log 2 + L/(d₁ : ℝ))
    (h₂ : log (m₂ : ℝ) ≤ log 2 + log ((32*m₁^2+1 : ℕ) : ℝ)/(d₂ : ℝ))
    (h₃ : log (m₃ : ℝ) ≤ log 2 + log ((16*m₂^2+1 : ℕ) : ℝ)/(d₃ : ℝ))
    (hcross : 8*(L/(d₁ : ℝ)/(d₂ : ℝ)/(d₃ : ℝ)) ≤ z) :
    (m₃ : ℝ)^2 ≤ radixLoss*exp z := by
  have hx₃ := radix_three_log hm₁ hm₂ hd₂ hd₃ h₁ h₂ h₃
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
  have g₂ : (1723/6144 : ℝ)*exp (-z) ≤ (1723/6144 : ℝ)^d₂ :=
    density_ceil (1723/6144) B z (by norm_num) hB (by unfold B; norm_num) hz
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
  have hnum : (N : ℝ)*((2/3)*exp (-z))*((1723/6144)*exp (-z))*((1/16)*exp (-z)) ≤
      (N : ℝ)*(2/3)^d₁*(1723/6144)^d₂*(1/16)^d₃ := by
    gcongr
  have hcancel : exp (-4*z)*exp z = exp (-z)*exp (-z)*exp (-z) := by
    rw [← exp_add, ← exp_add, ← exp_add]
    congr 1
    ring
  have hpos : 0 < D₁*D₂*D₃*radixLoss := by
    have hp : 0 < radixLoss := by unfold radixLoss; positivity
    exact mul_pos (mul_pos (mul_pos hDs.1 hDs.2.1) hDs.2.2) hp
  change (N : ℝ)*(2/3)*(1723/6144)*(1/16)*exp (-4*z)/(D₁*D₂*D₃*radixLoss) ≤ _
  calc
    _ = (N : ℝ)*((2/3)*exp (-z))*((1723/6144)*exp (-z))*((1/16)*exp (-z)) /
        (D₁*D₂*D₃*radixLoss*exp z) := by
      apply (div_eq_div_iff hpos.ne' (mul_pos hpos (exp_pos _)).ne').mpr
      calc
        _ = (N : ℝ)*(2/3)*(1723/6144)*(1/16)*(D₁*D₂*D₃*radixLoss)*
          (exp (-4*z)*exp z) := by ring
        _ = _ := by rw [hcancel]; ring
    _ ≤ _ := (div_le_div₀ (by positivity) hnum (by positivity) hden).trans
      (three_stage_nine_finite hk N m₁ d₁ m₂ d₂ m₃ d₃ hm₁ hm₂ hm₃ hcap₁ (by omega) (by omega))

theorem erdos_142_nine_explicit (N : ℕ) (hN : 1 ≤ N) :
    explicitBound N ≤ (Set.IsAPOfLengthFree.maxCard 9 N : ℝ) :=
  erdos_142_at_least_nine_explicit 9 N le_rfl hN

theorem erdos_142_ten_explicit (N : ℕ) (hN : 1 ≤ N) :
    explicitBound N ≤ (Set.IsAPOfLengthFree.maxCard 10 N : ℝ) :=
  erdos_142_at_least_nine_explicit 10 N (by decide) hN

private lemma log_lt_of_taylor {x y : ℝ} (hx : 0 ≤ x) (hy : 0 < y) (n : ℕ)
    (h : y < ∑ i ∈ range n, x^i / (i.factorial : ℝ)) : log y < x :=
  (log_lt_iff_lt_exp hy).2 (h.trans_le (sum_le_exp_of_nonneg hx n))

/-- A rational upper bound for the exact leading coefficient. -/
theorem leadingConstant_lt : leadingConstant < (7.356 : ℝ) := by
  have a : A < (0.4055 : ℝ) := log_lt_of_taylor (by norm_num) (by norm_num) 6
    (by norm_num [Finset.sum_range_succ, Nat.factorial])
  have b : B < (1.2715 : ℝ) := log_lt_of_taylor (by norm_num) (by norm_num) 9
    (by norm_num [Finset.sum_range_succ, Nat.factorial])
  have c : C < (2.7728 : ℝ) := log_lt_of_taylor (by norm_num) (by norm_num) 12
    (by norm_num [Finset.sum_range_succ, Nat.factorial])
  have hprod : 8*A*B*C ≤ (8 : ℝ)*0.4055*1.2715*2.7728 := by
    exact mul_le_mul (mul_le_mul (mul_le_mul_of_nonneg_left a.le (by norm_num)) b.le
      hB.le (by norm_num)) c.le hC.le (by norm_num)
  have hp := fourthRoot_pow (show 0 < 8*A*B*C by positivity [hA,hB,hC])
  have hfour : (fourthRoot (8*A*B*C))^4 < ((7.356 : ℝ)/4)^4 := by
    rw [hp]
    exact hprod.trans_lt (by norm_num)
  unfold leadingConstant
  by_contra! hn
  have hh : (7.356 : ℝ)/4 ≤ fourthRoot (8*A*B*C) := by linarith
  exact (not_le_of_gt hfour) (pow_le_pow_left₀ (by norm_num) hh 4)

/-- Wave Five improves the stated Wave Four cutoff with an exact real inequality. -/
theorem leadingConstant_lt_waveFour_cutoff : leadingConstant < (7.365610406345 : ℝ) :=
  leadingConstant_lt.trans (by norm_num)

noncomputable def fifthRoot (x : ℝ) : ℝ := exp (log x / 5)

private lemma fifthRoot_pow {x : ℝ} (hx : 0 < x) : fifthRoot x ^ (5 : ℕ) = x := by
  unfold fifthRoot
  rw [pow_succ, pow_succ, pow_succ, pow_two, ← exp_add, ← exp_add, ← exp_add, ← exp_add,
    show log x/5+log x/5+log x/5+log x/5+log x/5 = log x by ring, exp_log hx]

private lemma fifthRoot_mul {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    fifthRoot (x*y) = fifthRoot x*fifthRoot y := by
  rw [fifthRoot, log_mul hx.ne' hy.ne', add_div, exp_add]
  rfl

noncomputable def D : ℝ := log 256

noncomputable def fourStageRoot (N : ℕ) : ℝ :=
  fifthRoot (16*A*B*C*D*log (2*(N : ℝ)))

noncomputable def fourStageLeadingConstant : ℝ := 5*fifthRoot (16*A*B*C*D)

noncomputable def fourStageRadixLoss : ℝ := (2 : ℝ)^30*33^8*17^4*257^2

/-- Explicit Rankin bound with fifth-root logarithmic exponent. -/
noncomputable def fourStageBound (N : ℕ) : ℝ :=
  let z := fourStageRoot N
  (N : ℝ)*(2/3)*(1723/6144)*(1/16)*(1/256)*exp (-5*z) /
    ((1617*(z/A+1))*(400000017*(z/B+1))*(385*(z/C+1))*
      (32785*(z/D+1))*fourStageRadixLoss)

private lemma hD : 0 < D := log_pos (by norm_num)

theorem fourStageRoot_eq (N : ℕ) (hN : 1 ≤ N) :
    5*fourStageRoot N = fourStageLeadingConstant*fifthRoot (log (2*(N : ℝ))) := by
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hL : 0 < log (2*(N : ℝ)) := log_pos (by linarith)
  unfold fourStageRoot fourStageLeadingConstant
  rw [fifthRoot_mul (by positivity [hA,hB,hC,hD]) hL]
  ring

private lemma balance_four {a b c w L z d₁ d₂ d₃ d₄ : ℝ}
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hw : 0 < w) (hz : 0 < z)
    (hd₁ : 0 < d₁) (hd₂ : 0 < d₂) (hd₃ : 0 < d₃) (hd₄ : 0 < d₄)
    (h₁ : z ≤ a*d₁) (h₂ : z ≤ b*d₂) (h₃ : z ≤ c*d₃) (h₄ : z ≤ w*d₄)
    (hz₅ : z^5 = 16*a*b*c*w*L) :
    16*(L/d₁/d₂/d₃/d₄) ≤ z := by
  rw [div_div, div_div, div_div, ← mul_div_assoc]
  apply (div_le_iff₀ (by positivity : 0 < d₁*(d₂*(d₃*d₄)))).mpr
  apply (mul_le_mul_iff_right₀ (by positivity : 0 < a*b*c*w)).mp
  have h₁₂ := mul_le_mul h₁ h₂ hz.le (by positivity)
  have h₁₂₃ := mul_le_mul h₁₂ h₃ hz.le (by positivity)
  have h₁₂₃₄ := mul_le_mul h₁₂₃ h₄ hz.le (by positivity)
  calc
    _ = z^5 := by rw [hz₅]; ring
    _ = z*(z*z*z*z) := by ring
    _ ≤ z*((a*d₁)*(b*d₂)*(c*d₃)*(w*d₄)) := mul_le_mul_of_nonneg_left h₁₂₃₄ hz.le
    _ = _ := by ring

private lemma radix_four_square {m₁ m₂ m₃ m₄ d₁ d₂ d₃ d₄ : ℕ} {L z : ℝ}
    (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hm₃ : 0 < m₃) (hm₄ : 0 < m₄)
    (hd₂ : (1 : ℝ) ≤ d₂) (hd₃ : (1 : ℝ) ≤ d₃) (hd₄ : (1 : ℝ) ≤ d₄)
    (h₁ : log (m₁ : ℝ) ≤ log 2 + L/(d₁ : ℝ))
    (h₂ : log (m₂ : ℝ) ≤ log 2 + log ((32*m₁^2+1 : ℕ) : ℝ)/(d₂ : ℝ))
    (h₃ : log (m₃ : ℝ) ≤ log 2 + log ((16*m₂^2+1 : ℕ) : ℝ)/(d₃ : ℝ))
    (h₄ : log (m₄ : ℝ) ≤ log 2 + log ((256*m₃^2+1 : ℕ) : ℝ)/(d₄ : ℝ))
    (hcross : 16*(L/(d₁ : ℝ)/(d₂ : ℝ)/(d₃ : ℝ)/(d₄ : ℝ)) ≤ z) :
    (m₄ : ℝ)^2 ≤ fourStageRadixLoss*exp z := by
  have hlog2 : 0 ≤ log (2 : ℝ) := log_nonneg (by norm_num)
  have hlog33 : 0 ≤ log (33 : ℝ) := log_nonneg (by norm_num)
  have hlog17 : 0 ≤ log (17 : ℝ) := log_nonneg (by norm_num)
  have hlog257 : 0 ≤ log (257 : ℝ) := log_nonneg (by norm_num)
  have hx₃ := radix_three_log hm₁ hm₂ hd₂ hd₃ h₁ h₂ h₃
  have H₄ := log_capacity 256 m₃ hm₃
  norm_num only [Nat.cast_ofNat, show (256+1 : ℝ)=257 by norm_num] at H₄
  have hx₄ : log (m₄ : ℝ) ≤ 15*log 2+4*log 33+2*log 17+log 257+
      8*(L/(d₁ : ℝ)/(d₂ : ℝ)/(d₃ : ℝ)/(d₄ : ℝ)) := by
    have H := log_radix_next hd₄ hx₃ (p := log 257) (by positivity)
    rw [mul_div_assoc] at H
    have H' := div_le_div_of_nonneg_right H₄ (zero_le_one.trans hd₄)
    linarith
  have hp : 0 < fourStageRadixLoss := by unfold fourStageRadixLoss; positivity
  have hlog : log fourStageRadixLoss = 30*log 2+8*log 33+4*log 17+2*log 257 := by
    unfold fourStageRadixLoss
    rw [log_mul (by positivity) (by positivity), log_mul (by positivity) (by positivity),
      log_mul (by positivity) (by positivity), log_pow, log_pow, log_pow, log_pow]
    norm_num only [Nat.cast_ofNat]
  apply (log_le_log_iff (by positivity) (mul_pos hp (exp_pos _))).mp
  rw [log_pow, log_mul hp.ne' (exp_pos _).ne', log_exp, hlog]
  norm_num only [Nat.cast_ofNat]
  linarith

/-- Four radix stages give an explicit fifth-root logarithmic bound for every positive N. -/
theorem erdos_142_at_least_seventeen_explicit (k N : ℕ) (hk : 17 ≤ k) (hN : 1 ≤ N) :
    fourStageBound N ≤ (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  let L := log (2*(N : ℝ))
  let z := fourStageRoot N
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hL : 0 < L := log_pos (by linarith)
  have hz : 0 < z := exp_pos _
  have hz₅ : z^5 = 16*A*B*C*D*L := fifthRoot_pow (by positivity [hA,hB,hC,hD])
  let d₁ := ⌈z/A⌉₊
  let d₂ := ⌈z/B⌉₊
  let d₃ := ⌈z/C⌉₊
  let d₄ := ⌈z/D⌉₊
  obtain ⟨hd₁,hd₁r,h₁l,h₁u⟩ := ceil_dimension z A hz hA
  obtain ⟨hd₂,hd₂r,h₂l,h₂u⟩ := ceil_dimension z B hz hB
  obtain ⟨hd₃,hd₃r,h₃l,h₃u⟩ := ceil_dimension z C hz hC
  obtain ⟨hd₄,hd₄r,h₄l,h₄u⟩ := ceil_dimension z D hz hD
  change 0 < d₁ at hd₁
  change 0 < d₂ at hd₂
  change 0 < d₃ at hd₃
  change 0 < d₄ at hd₄
  have hcross := balance_four hA hB hC hD hz (zero_lt_one.trans_le hd₁r)
    (zero_lt_one.trans_le hd₂r) (zero_lt_one.trans_le hd₃r) (zero_lt_one.trans_le hd₄r)
    h₁l h₂l h₃l h₄l hz₅
  obtain ⟨m₁,hm₁,hcap₁,hm₁u⟩ := radixCeilLog (2*N) d₁ (by omega) hd₁
  obtain ⟨m₂,hm₂,hcap₂,hm₂u⟩ := radixCeilLog (32*m₁^2+1) d₂ (by omega) hd₂
  obtain ⟨m₃,hm₃,hcap₃,hm₃u⟩ := radixCeilLog (16*m₂^2+1) d₃ (by omega) hd₃
  obtain ⟨m₄,hm₄,hcap₄,hm₄u⟩ := radixCeilLog (256*m₃^2+1) d₄ (by omega) hd₄
  have hm₁u' : log (m₁ : ℝ) ≤ log 2 + L/(d₁ : ℝ) := by
    simpa only [L, Nat.cast_mul, Nat.cast_ofNat] using hm₁u
  have hm₄sq := radix_four_square hm₁ hm₂ hm₃ hm₄ hd₂r hd₃r hd₄r hm₁u' hm₂u hm₃u hm₄u hcross
  have hm₄r : (1 : ℝ) ≤ m₄ := by exact_mod_cast hm₄
  have hm₄one : (1 : ℝ) ≤ (m₄ : ℝ)^2 := by nlinarith
  have g₁ : (2/3 : ℝ)*exp (-z) ≤ (2/3 : ℝ)^d₁ :=
    density_ceil (2/3) A z (by norm_num) hA (by unfold A; norm_num) hz
  have g₂ : (1723/6144 : ℝ)*exp (-z) ≤ (1723/6144 : ℝ)^d₂ :=
    density_ceil (1723/6144) B z (by norm_num) hB (by unfold B; norm_num) hz
  have g₃ : (1/16 : ℝ)*exp (-z) ≤ (1/16 : ℝ)^d₃ :=
    density_ceil (1/16) C z (by norm_num) hC (by unfold C; norm_num) hz
  have g₄ : (1/256 : ℝ)*exp (-z) ≤ (1/256 : ℝ)^d₄ :=
    density_ceil (1/256) D z (by norm_num) hD (by unfold D; norm_num) hz
  let D₁ := 1617*(z/A+1)
  let D₂ := 400000017*(z/B+1)
  let D₃ := 385*(z/C+1)
  let D₄ := 32785*(z/D+1)
  have hD₁ : 1600*(d₁ : ℝ)+17 ≤ D₁ := by
    change (d₁ : ℝ) ≤ z/A+1 at h₁u
    dsimp [D₁]
    linarith [div_pos hz hA]
  have hD₂ : (quadraticScale : ℝ)*(d₂ : ℝ)+17 ≤ D₂ := by
    change (d₂ : ℝ) ≤ z/B+1 at h₂u
    norm_num [D₂,quadraticScale]
    linarith [div_pos hz hB]
  have hD₃ : 128*(d₃ : ℝ)+257 ≤ D₃ := by
    change (d₃ : ℝ) ≤ z/C+1 at h₃u
    dsimp [D₃]
    linarith [div_pos hz hC]
  have hradix : 0 < fourStageRadixLoss := by unfold fourStageRadixLoss; positivity
  have hD₄ : 32768*(m₄ : ℝ)^2*d₄+17 ≤ D₄*fourStageRadixLoss*exp z := by
    change (d₄ : ℝ) ≤ z/D+1 at h₄u
    calc
      _ ≤ 32785*(m₄ : ℝ)^2*d₄ := by
        have h := one_le_mul_of_one_le_of_one_le hm₄one hd₄r
        linarith only [h, show (32785 : ℝ)*(m₄ : ℝ)^2*d₄ =
          32768*(m₄ : ℝ)^2*d₄+17*((m₄ : ℝ)^2*d₄) by ring]
      _ ≤ 32785*(fourStageRadixLoss*exp z)*(z/D+1) := by gcongr
      _ = _ := by dsimp [D₄]; ring
  have hDs : 0 < D₁ ∧ 0 < D₂ ∧ 0 < D₃ ∧ 0 < D₄ := by
    dsimp [D₁,D₂,D₃,D₄]
    exact ⟨by positivity [hA], by positivity [hB], by positivity [hC], by positivity [hD]⟩
  have hden : (1600*(d₁ : ℝ)+17)*((quadraticScale : ℝ)*d₂+17)*
      (128*(d₃ : ℝ)+257)*(32768*(m₄ : ℝ)^2*d₄+17) ≤
      D₁*D₂*D₃*D₄*fourStageRadixLoss*exp z := by
    calc
      _ ≤ D₁*D₂*D₃*(D₄*fourStageRadixLoss*exp z) := by
        exact mul_le_mul
          (mul_le_mul (mul_le_mul hD₁ hD₂ (by positivity) hDs.1.le) hD₃ (by positivity)
            (mul_nonneg hDs.1.le hDs.2.1.le)) hD₄ (by positivity)
          (mul_nonneg (mul_nonneg hDs.1.le hDs.2.1.le) hDs.2.2.1.le)
      _ = _ := by ring
  have hnum : (N : ℝ)*((2/3)*exp (-z))*((1723/6144)*exp (-z))*((1/16)*exp (-z))*
      ((1/256)*exp (-z)) ≤ (N : ℝ)*(2/3)^d₁*(1723/6144)^d₂*(1/16)^d₃*(1/256)^d₄ := by
    gcongr
  have hcancel : exp (-5*z)*exp z = exp (-z)*exp (-z)*exp (-z)*exp (-z) := by
    rw [← exp_add, ← exp_add, ← exp_add, ← exp_add]
    congr 1
    ring
  have hpos : 0 < D₁*D₂*D₃*D₄*fourStageRadixLoss :=
    mul_pos (mul_pos (mul_pos (mul_pos hDs.1 hDs.2.1) hDs.2.2.1) hDs.2.2.2) hradix
  change (N : ℝ)*(2/3)*(1723/6144)*(1/16)*(1/256)*exp (-5*z)/
    (D₁*D₂*D₃*D₄*fourStageRadixLoss) ≤ _
  calc
    _ = (N : ℝ)*((2/3)*exp (-z))*((1723/6144)*exp (-z))*((1/16)*exp (-z))*
        ((1/256)*exp (-z))/(D₁*D₂*D₃*D₄*fourStageRadixLoss*exp z) := by
      apply (div_eq_div_iff hpos.ne' (mul_pos hpos (exp_pos _)).ne').mpr
      calc
        _ = (N : ℝ)*(2/3)*(1723/6144)*(1/16)*(1/256)*(D₁*D₂*D₃*D₄*fourStageRadixLoss)*
          (exp (-5*z)*exp z) := by ring
        _ = _ := by rw [hcancel]; ring
    _ ≤ _ := (div_le_div₀ (by positivity) hnum (by positivity) hden).trans
      (four_stage_finite hk N m₁ d₁ m₂ d₂ m₃ d₃ m₄ d₄ hm₁ hm₂ hm₃ hm₄ hcap₁
        (by omega) (by omega) (by omega))

end Erdos142WaveFive
