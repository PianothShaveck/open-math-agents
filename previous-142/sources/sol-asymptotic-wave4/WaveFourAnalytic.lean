module

public import WaveThreeGrid
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

@[expose] public section

namespace Erdos142WaveFour

open Real

lemma radixCeilLog (C d : ℕ) (hC : 1 ≤ C) (hd : 0 < d) :
    ∃ m : ℕ, 0 < m ∧ C ≤ m^d ∧
      log (m : ℝ) ≤ log 2 + log (C : ℝ)/(d : ℝ) := by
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
  have hum := (log_le_log_iff hm (by positivity : 0 < 2*exp t)).2 hu
  rw [log_mul (by norm_num) (exp_pos _).ne', log_exp] at hum
  refine ⟨m, by exact_mod_cast hm, ?_, hum⟩
  have hlog : t ≤ log (m : ℝ) := (le_log_iff_exp_le hm).2 hl
  have hprod : log (C : ℝ) ≤ (d : ℝ)*log (m : ℝ) := by
    rw [mul_comm]
    exact (div_le_iff₀ hdR).mp hlog
  have hcap : (C : ℝ) ≤ (m : ℝ)^d := by
    apply (log_le_log_iff (zero_lt_one.trans_le hCr) (pow_pos hm _)).1
    simpa only [log_pow] using hprod
  exact_mod_cast hcap

lemma density_ceil (ρ A z : ℝ) (hρ : 0 < ρ) (hA : 0 < A)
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

lemma ceil_dimension (z a : ℝ) (hz : 0 < z) (ha : 0 < a) :
    let d := ⌈z/a⌉₊
    0 < d ∧ (1 : ℝ) ≤ d ∧ z ≤ a*d ∧ (d : ℝ) ≤ z/a+1 := by
  let d := ⌈z/a⌉₊
  have h₀ : z/a ≤ (d : ℝ) := Nat.le_ceil _
  have hd : 0 < d := by exact_mod_cast (div_pos hz ha).trans_le h₀
  refine ⟨hd, by exact_mod_cast hd, ?_, (Nat.ceil_lt_add_one (div_pos hz ha).le).le⟩
  rw [mul_comm]
  exact (div_le_iff₀ ha).mp h₀

lemma log_capacity (P m : ℕ) (hm : 0 < m) :
    log ((P*m^2+1 : ℕ) : ℝ) ≤ log ((P : ℝ)+1)+2*log (m : ℝ) := by
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hm2 : (1 : ℝ) ≤ (m : ℝ)^2 := by nlinarith
  have hp : (0 : ℝ) < (P : ℝ)+1 := by positivity
  have h : ((P*m^2+1 : ℕ) : ℝ) ≤ ((P : ℝ)+1)*(m : ℝ)^2 := by
    push_cast
    rw [add_mul, one_mul]
    linarith
  have H := (log_le_log_iff (by positivity : 0 < ((P*m^2+1 : ℕ) : ℝ))
    (by positivity : 0 < ((P : ℝ)+1)*(m : ℝ)^2)).mpr h
  rwa [log_mul hp.ne' (by positivity), log_pow, Nat.cast_ofNat] at H

lemma log_radix_next {d X p u v : ℝ} (hd : 1 ≤ d) (h : X ≤ u+v) (hu : 0 ≤ p+2*u) :
    (p+2*X)/d ≤ p+2*u+2*(v/d) := by
  have hd' : 0 < d := zero_lt_one.trans_le hd
  calc
    _ ≤ (p+2*u+2*v)/d := (div_le_div_iff_of_pos_right hd').mpr (by linarith)
    _ = (p+2*u)/d+2*(v/d) := by ring
    _ ≤ _ := add_le_add_left ((div_le_iff₀ hd').mpr (le_mul_of_one_le_right hu hd)) _

end Erdos142WaveFour
