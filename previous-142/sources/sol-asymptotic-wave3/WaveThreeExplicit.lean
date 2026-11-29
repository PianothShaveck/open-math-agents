module

public import WaveThreeOuter
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

@[expose] public section

namespace Erdos142WaveThree

open Real

private lemma radixCeil (C d : ℕ) (hC : 1 ≤ C) (hd : 0 < d) :
    ∃ m : ℕ, 0 < m ∧ C ≤ m^d ∧
      (m : ℝ) ≤ 2*exp (log (C : ℝ)/(d : ℝ)) := by
  have hCr : (1 : ℝ) ≤ C := by exact_mod_cast hC
  have hdR : (0 : ℝ) < d := by exact_mod_cast hd
  let t := log (C : ℝ)/(d : ℝ)
  have ht : 0 ≤ t := div_nonneg (log_nonneg hCr) hdR.le
  let m := ⌈exp t⌉₊
  have hl : exp t ≤ (m : ℝ) := Nat.le_ceil _
  have hm : (0 : ℝ) < m := (exp_pos t).trans_le hl
  have hu : (m : ℝ) ≤ 2*exp t := by
    have h := Nat.ceil_lt_add_one (exp_nonneg t)
    have h₁ : 1 ≤ exp t := by simpa using exp_monotone ht
    linarith
  refine ⟨m, by exact_mod_cast hm, ?_, hu⟩
  have hlog : t ≤ log (m : ℝ) := (le_log_iff_exp_le hm).2 hl
  have hprod : log (C : ℝ) ≤ (d : ℝ)*log (m : ℝ) := by
    dsimp [t] at hlog
    rw [mul_comm]
    exact (div_le_iff₀ hdR).mp hlog
  have hcap : (C : ℝ) ≤ (m : ℝ)^d := by
    apply (log_le_log_iff (zero_lt_one.trans_le hCr) (pow_pos hm _)).1
    simpa only [log_pow] using hprod
  exact_mod_cast hcap

/-- The positive real cube root on its positive domain. -/
noncomputable def cubeRoot (x : ℝ) : ℝ := exp (log x / 3)

theorem cubeRoot_cube {x : ℝ} (hx : 0 < x) : cubeRoot x ^ (3 : ℕ) = x := by
  unfold cubeRoot
  rw [pow_succ, pow_two, ← exp_add, ← exp_add, show log x/3+log x/3+log x/3 = log x by ring,
    exp_log hx]

theorem cubeRoot_mul {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    cubeRoot (x*y) = cubeRoot x*cubeRoot y := by
  rw [cubeRoot, log_mul hx.ne' hy.ne', add_div, exp_add]
  rfl

noncomputable def exponentRoot (ρ₁ ρ₂ : ℝ) (N : ℕ) : ℝ :=
  cubeRoot (4 * log ρ₁⁻¹ * log ρ₂⁻¹ * log (2*(N : ℝ)))

noncomputable def explicitBound (ρ₁ ρ₂ : ℝ) (Q N : ℕ) : ℝ :=
  let A := log ρ₁⁻¹
  let B := log ρ₂⁻¹
  let z := exponentRoot ρ₁ ρ₂ N
  (N : ℝ)*ρ₁*ρ₂*exp (-3*z) /
    ((1617*(z/A+1)) * (4*((shellScale : ℝ)+1)*(16*(Q : ℝ)+1)^2*(z/B+1)))

private lemma density_ceil (ρ A z : ℝ) (hρ : 0 < ρ) (hA : 0 < A)
    (hlog : A = log ρ⁻¹) (hz : 0 < z) :
    ρ * exp (-z) ≤ ρ ^ ⌈z/A⌉₊ := by
  have hd : (⌈z/A⌉₊ : ℝ) ≤ z/A+1 :=
    (Nat.ceil_lt_add_one (div_pos hz hA).le).le
  have hlog' : log ρ = -A := by rw [hlog, log_inv, neg_neg]
  conv_lhs => rw [← exp_log hρ, ← exp_add]
  rw [← exp_log (pow_pos hρ _), log_pow, hlog']
  apply exp_monotone
  have h := mul_le_mul_of_nonneg_left hd hA.le
  rw [mul_add, mul_one, mul_div_cancel₀ z hA.ne'] at h
  linarith

theorem two_stage_explicit {k : ℕ} (A₀ : AffineStage k) (B₀ : TerminalBlock k)
    (N : ℕ) (hN : 0 < N)
    (hA₀ : 0 < A₀.B.density ∧ A₀.B.density < 1)
    (hB₀ : 0 < B₀.B.density ∧ B₀.B.density < 1) :
    explicitBound A₀.B.density B₀.B.density B₀.Q N ≤
      (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  let ρ₁ := A₀.B.density
  let ρ₂ := B₀.B.density
  let A := log ρ₁⁻¹
  let B := log ρ₂⁻¹
  let L := log (2*(N : ℝ))
  let z := exponentRoot ρ₁ ρ₂ N
  have hA : 0 < A := log_pos ((one_lt_inv₀ hA₀.1).2 hA₀.2)
  have hB : 0 < B := log_pos ((one_lt_inv₀ hB₀.1).2 hB₀.2)
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hL : 0 < L := log_pos (by linarith)
  have hx : 0 < 4*A*B*L := by positivity
  have hz : 0 < z := exp_pos _
  have hz3 : z^3 = 4*A*B*L := cubeRoot_cube hx
  let d₁ := ⌈z/A⌉₊
  let d₂ := ⌈z/B⌉₊
  have h₁l : z/A ≤ (d₁ : ℝ) := Nat.le_ceil _
  have h₂l : z/B ≤ (d₂ : ℝ) := Nat.le_ceil _
  have h₁u : (d₁ : ℝ) ≤ z/A+1 := (Nat.ceil_lt_add_one (div_pos hz hA).le).le
  have h₂u : (d₂ : ℝ) ≤ z/B+1 := (Nat.ceil_lt_add_one (div_pos hz hB).le).le
  have hd₁r : (0 : ℝ) < d₁ := (div_pos hz hA).trans_le h₁l
  have hd₂r : (0 : ℝ) < d₂ := (div_pos hz hB).trans_le h₂l
  have hd₁ : 0 < d₁ := by exact_mod_cast hd₁r
  have hd₂ : 0 < d₂ := by exact_mod_cast hd₂r
  have hd₂one : (1 : ℝ) ≤ d₂ := by exact_mod_cast hd₂
  have hcross : 4*L/((d₁ : ℝ)*(d₂ : ℝ)) ≤ z := by
    apply (div_le_iff₀ (mul_pos hd₁r hd₂r)).2
    have hl : z*z ≤ A*(d₁ : ℝ)*(B*(d₂ : ℝ)) := by
      rw [mul_comm A, mul_comm B]
      exact mul_le_mul ((div_le_iff₀ hA).1 h₁l) ((div_le_iff₀ hB).1 h₂l)
        hz.le (by positivity)
    have hp := mul_le_mul_of_nonneg_left hl hz.le
    apply (mul_le_mul_iff_right₀ (show 0 < A*B by positivity)).mp
    calc
      _ = 4*A*B*L := by ring
      _ = z*(z*z) := by rw [← hz3]; ring
      _ ≤ z*(A*(d₁ : ℝ)*(B*(d₂ : ℝ))) := hp
      _ = _ := by ring
  obtain ⟨m₁,hm₁,hcap₁,hm₁u⟩ := radixCeil (2*N) d₁ (by omega) hd₁
  let C := 4*B₀.Q*m₁^2+1
  obtain ⟨m₂,hm₂,hcap₂,hm₂u⟩ := radixCeil C d₂ (by dsimp [C]; omega) hd₂
  have hm₁u' : (m₁ : ℝ) ≤ 2*exp (L/(d₁ : ℝ)) := by simpa only [Nat.cast_mul, Nat.cast_ofNat] using hm₁u
  let P : ℝ := 16*(B₀.Q : ℝ)+1
  have hP : 1 ≤ P := le_add_of_nonneg_left (by positivity)
  have hPr : 0 < P := zero_lt_one.trans_le hP
  have hexp : 1 ≤ exp (2*(L/(d₁ : ℝ))) := by
    have h := exp_monotone (by positivity : (0 : ℝ) ≤ 2*(L/(d₁ : ℝ)))
    simpa using h
  have hC : (C : ℝ) ≤ P*exp (2*(L/(d₁ : ℝ))) := by
    have hs : (m₁ : ℝ)^2 ≤ (2*exp (L/(d₁ : ℝ)))^2 := by gcongr
    have hh : exp (2*(L/(d₁ : ℝ))) = (exp (L/(d₁ : ℝ)))^2 := by
      rw [two_mul, exp_add, pow_two]
    dsimp [C, P]
    push_cast
    rw [hh] at hexp ⊢
    have H := mul_le_mul_of_nonneg_left hs (show (0 : ℝ) ≤ 4*(B₀.Q : ℝ) by positivity)
    nlinarith
  have hCL : log (C : ℝ) ≤ log P+2*(L/(d₁ : ℝ)) := by
    have h := (log_le_log_iff (show 0 < (C : ℝ) by dsimp [C]; positivity)
      (mul_pos hPr (exp_pos _))).2 hC
    rwa [log_mul hPr.ne' (exp_pos _).ne', log_exp] at h
  have hlogC : 2*(log (C : ℝ)/(d₂ : ℝ)) ≤ 2*log P+z := by
    have hp : log P/(d₂ : ℝ) ≤ log P := by
      apply (div_le_iff₀ hd₂r).2
      exact le_mul_of_one_le_right (log_nonneg hP) hd₂one
    have hu := (div_le_div_iff_of_pos_right hd₂r).2 hCL
    rw [add_div] at hu
    have hc : 2*((2*(L/(d₁ : ℝ)))/(d₂ : ℝ)) ≤ z := by
      convert hcross using 1
      field_simp
      ring
    linarith
  have hm₂bound : (m₂ : ℝ)^2 ≤ 4*P^2*exp z := by
    have hp : (m₂ : ℝ)^2 ≤ (2*exp (log (C : ℝ)/(d₂ : ℝ)))^2 := by gcongr
    calc
      _ ≤ _ := hp
      _ = 4*exp (2*(log (C : ℝ)/(d₂ : ℝ))) := by
        conv_rhs => rw [two_mul, exp_add]
        ring
      _ ≤ 4*exp (2*log P+z) := mul_le_mul_of_nonneg_left (exp_monotone hlogC) (by norm_num)
      _ = _ := by rw [exp_add, two_mul, exp_add, exp_log hPr]; ring
  have hm₂one : (1 : ℝ) ≤ m₂ := by exact_mod_cast hm₂
  have hmd : 1 ≤ (m₂ : ℝ)^2*(d₂ : ℝ) := by
    apply one_le_mul_of_one_le_of_one_le ?_ hd₂one
    nlinarith
  let D₁ := 1617*(z/A+1)
  let D₂ := 4*((shellScale : ℝ)+1)*P^2*(z/B+1)
  have hD₁ : 1600*(d₁ : ℝ)+17 ≤ D₁ := by
    dsimp [D₁]
    linarith [div_pos hz hA]
  have hD₂ : (shellScale : ℝ)*(m₂ : ℝ)^2*d₂+1 ≤ D₂*exp z := calc
    _ ≤ ((shellScale : ℝ)+1)*(m₂ : ℝ)^2*d₂ := by nlinarith
    _ ≤ ((shellScale : ℝ)+1)*(4*P^2*exp z)*(z/B+1) := by gcongr
    _ = _ := by dsimp [D₂]; ring
  have hden : (1600*(d₁ : ℝ)+17)*((shellScale : ℝ)*(m₂ : ℝ)^2*d₂+1) ≤ D₁*D₂*exp z := calc
    _ ≤ D₁*(D₂*exp z) := mul_le_mul hD₁ hD₂ (by positivity) (by dsimp [D₁]; positivity)
    _ = _ := (mul_assoc _ _ _).symm
  have hρ₁ := density_ceil ρ₁ A z hA₀.1 hA rfl hz
  have hρ₂ := density_ceil ρ₂ B z hB₀.1 hB rfl hz
  have hnum : (N : ℝ)*(ρ₁*exp (-z))*(ρ₂*exp (-z)) ≤ (N : ℝ)*ρ₁^d₁*ρ₂^d₂ := by
    have hρ₁p : 0 < ρ₁ := hA₀.1
    have hρ₂p : 0 < ρ₂ := hB₀.1
    gcongr
  have hcancel : exp (-3*z) * exp z = exp (-z)*exp (-z) := by
    rw [← exp_add, ← exp_add]
    congr 1
    ring
  have hDpos : 0 < D₁*D₂ := by dsimp [D₁,D₂]; positivity
  change (N : ℝ)*ρ₁*ρ₂*exp (-3*z)/(D₁*D₂) ≤ _
  calc
    _ = (N : ℝ)*(ρ₁*exp (-z))*(ρ₂*exp (-z))/(D₁*D₂*exp z) := by
      apply (div_eq_div_iff hDpos.ne' (mul_pos hDpos (exp_pos _)).ne').2
      calc
        _ = (N : ℝ)*ρ₁*ρ₂*(D₁*D₂)*(exp (-3*z)*exp z) := by ring
        _ = _ := by rw [hcancel]; ring
    _ ≤ (N : ℝ)*ρ₁^d₁*ρ₂^d₂ /
      ((1600*(d₁ : ℝ)+17)*((shellScale : ℝ)*(m₂ : ℝ)^2*d₂+1)) := by
      have hρ₁p : 0 < ρ₁ := hA₀.1
      have hρ₂p : 0 < ρ₂ := hB₀.1
      exact div_le_div₀ (by positivity) hnum (by positivity) hden
    _ ≤ _ := two_stage_finite A₀ B₀ N m₁ d₁ m₂ d₂ hm₁ hm₂ hcap₁ (by dsimp [C] at hcap₂; omega)

#print axioms Erdos142WaveThree.two_stage_explicit

end Erdos142WaveThree
