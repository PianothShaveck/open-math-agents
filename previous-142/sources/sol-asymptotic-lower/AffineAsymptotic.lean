module

public import AffineLowerBound
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.Real.Sqrt

@[expose] public section

/-!
# Explicit optimization of the five-term affine-block bound
-/

namespace Erdos142Asymptotic

open Real

/-- Optimizing the radix grid and the number of coordinates gives a square-root
logarithmic exponent with coefficient \(2\sqrt{2\log(5/3)}\). -/
theorem affine_r_five_explicit (N : ℕ) (hN : 0 < N) :
    let L := log (2 * (N : ℝ))
    let z := √(log (5/3) * L / 2)
    (N : ℝ) * (3/5) * exp (-4*z) / (900 * (L/z + 1)) ≤
      (Set.IsAPOfLengthFree.maxCard 5 N : ℝ) := by
  let L := log (2 * (N : ℝ))
  let A := log (5/3 : ℝ)
  let z := √(A * L / 2)
  change (N : ℝ) * (3/5) * exp (-4*z) / (900 * (L/z + 1)) ≤ _
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hL : 0 < L := log_pos (by linarith)
  have hA : 0 < A := log_pos (by norm_num)
  have hz : 0 < z := sqrt_pos.2 (by positivity)
  have hz₂ : z ^ 2 = A * L / 2 := sq_sqrt (by positivity)
  have hLz : 0 < L/z := div_pos hL hz
  let m := ⌈exp z⌉₊
  let d := ⌈L/z⌉₊
  have hml : exp z ≤ (m : ℝ) := Nat.le_ceil _
  have hmu : (m : ℝ) ≤ 2 * exp z := by
    have h := Nat.ceil_lt_add_one (exp_nonneg z)
    have h₁ := exp_monotone hz.le
    rw [exp_zero] at h₁
    linarith
  have hdl : L/z ≤ (d : ℝ) := Nat.le_ceil _
  have hdu : (d : ℝ) ≤ L/z + 1 := (Nat.ceil_lt_add_one hLz.le).le
  have hmr : (0 : ℝ) < m := (exp_pos z).trans_le hml
  have hdr : (0 : ℝ) < d := hLz.trans_le hdl
  have hm : 0 < m := by exact_mod_cast hmr
  have hd : 0 < d := by exact_mod_cast hdr
  have hcapacity : 2 * N ≤ m ^ d := by
    have hlog : z ≤ log (m : ℝ) := (le_log_iff_exp_le hmr).2 hml
    have hprod : L ≤ (d : ℝ) * log (m : ℝ) := calc
      L ≤ (d : ℝ) * z := (div_le_iff₀ hz).mp hdl
      _ ≤ (d : ℝ) * log (m : ℝ) := mul_le_mul_of_nonneg_left hlog hdr.le
    have hval : (2 : ℝ) * N ≤ (m : ℝ) ^ d := by
      apply (log_le_log_iff (by positivity) (pow_pos hmr _)).1
      rw [log_pow]
      exact hprod
    exact_mod_cast hval
  have hscale : A * (L / z) = 2 * z := by
    rw [← mul_div_assoc, div_eq_iff hz.ne']
    linarith
  have hlogA : log (3/5 : ℝ) = -A := by
    change _ = - log (5/3 : ℝ)
    rw [← log_inv]
    norm_num
  have hexpA : exp (-A) = (3/5 : ℝ) := by rw [← hlogA, exp_log (by norm_num)]
  have hdensity : (3/5 : ℝ) * exp (-2*z) ≤ (3/5 : ℝ)^d := by
    conv_lhs => rw [← hexpA, ← exp_add]
    rw [← exp_log (show 0 < (3/5 : ℝ)^d by positivity), log_pow, hlogA]
    apply exp_monotone
    have h := mul_le_mul_of_nonneg_left hdu hA.le
    rw [mul_add, hscale, mul_one] at h
    linarith
  have hden : 225 * (d : ℝ) * (m : ℝ)^2 ≤ 900 * (L/z+1) * exp (2*z) := by
    have hms : (m : ℝ)^2 ≤ (2 * exp z)^2 := by gcongr
    calc
      _ ≤ 225 * (L/z+1) * (2*exp z)^2 := by gcongr
      _ = _ := by rw [show 2*z = z+z by ring, exp_add]; ring
  have hdenPos : 0 < 225 * (d : ℝ) * (m : ℝ)^2 := by positivity
  have hdenPos' : 0 < 900 * (L/z+1) * exp (2*z) := by positivity
  calc
    _ = (N : ℝ) * ((3/5) * exp (-2*z)) / (900 * (L/z+1) * exp (2*z)) := by
      have h : exp (-4*z) * exp (2*z) = exp (-2*z) := by rw [← exp_add]; congr 1; ring
      apply (div_eq_div_iff (by positivity) hdenPos'.ne').mpr
      calc
        _ = (N : ℝ) * (3/5) * (900 * (L/z+1)) * (exp (-4*z) * exp (2*z)) := by ring
        _ = _ := by rw [h]; ring
    _ ≤ (N : ℝ) * (3/5)^d / (225 * (d : ℝ) * (m : ℝ)^2) := by
      apply div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_left hdensity (by positivity)) hdenPos hden
    _ ≤ (Set.IsAPOfLengthFree.maxCard 5 N : ℝ) := affine_r_five_finite N m d hm hd hcapacity

end Erdos142Asymptotic

#print axioms Erdos142Asymptotic.affine_r_five_explicit
