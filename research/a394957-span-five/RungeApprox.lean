import RungeApproxData

namespace PascalSpanFive
namespace Approx

open Sieve

theorem residual_bound {t : ℝ} (ht : 0 ≤ t) (ht' : t ≤ 1/1000)
    (hbt : 1 ≤ (cutoff : ℝ)*t) :
    |scaled t (approx t)| ≤ 12000*(parameters.tolerance : ℝ)*t^2 := by
  have hd : 0 < (parameters.denominator : ℝ) := by norm_num [parameters]
  let a0 : ℝ := c0
  let a1 : ℝ := (c1 : ℝ)*t
  let a2 : ℝ := (c2 : ℝ)*t^2
  let a3 : ℝ := (c3 : ℝ)*t^3
  let a4 : ℝ := (c4 : ℝ)*t^4
  let a5 : ℝ := (c5 : ℝ)*t^5
  have triangle : |a0+a1+a2+a3+a4+a5| ≤ |a0|+|a1|+|a2|+|a3|+|a4|+|a5| := by
    linarith only [abs_add_le a0 a1, abs_add_le (a0+a1) a2, abs_add_le (a0+a1+a2) a3,
      abs_add_le (a0+a1+a2+a3) a4, abs_add_le (a0+a1+a2+a3+a4) a5]
  dsimp only [a0,a1,a2,a3,a4,a5] at triangle
  simp only [abs_mul, abs_pow, abs_of_nonneg ht] at triangle
  have s0 : |(c0 : ℝ)| ≤ |(c0 : ℝ)| * (cutoff : ℝ)^2 * t^2 := by
    have hs := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 1) hbt 2
    have := mul_le_mul_of_nonneg_left hs (abs_nonneg (c0 : ℝ))
    nlinarith only [this]
  have s1 : |(c1 : ℝ)| * t ≤ |(c1 : ℝ)| * (cutoff : ℝ) * t^2 := by
    have := mul_le_mul_of_nonneg_left hbt (mul_nonneg (abs_nonneg (c1 : ℝ)) ht)
    nlinarith only [this]
  have t3 : t^3 ≤ (1/1000)*t^2 := by
    have := mul_le_mul_of_nonneg_right ht' (sq_nonneg t)
    nlinarith only [this]
  have t4 : t^4 ≤ (1/1000)^2*t^2 := by
    have := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ht ht' 2) (sq_nonneg t)
    nlinarith only [this]
  have t5 : t^5 ≤ (1/1000)^3*t^2 := by
    have := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ ht ht' 3) (sq_nonneg t)
    nlinarith only [this]
  have s3 := mul_le_mul_of_nonneg_left t3 (abs_nonneg (c3 : ℝ))
  have s4 := mul_le_mul_of_nonneg_left t4 (abs_nonneg (c4 : ℝ))
  have s5 := mul_le_mul_of_nonneg_left t5 (abs_nonneg (c5 : ℝ))
  have sb := mul_le_mul_of_nonneg_right budget (sq_nonneg t)
  have main : (parameters.denominator : ℝ)^5 * |scaled t (approx t)| ≤
      (parameters.denominator : ℝ)^5 * (12000*(parameters.tolerance : ℝ)*t^2) := by
    rw [← abs_of_nonneg (pow_nonneg hd.le 5), ← abs_mul, residual]
    rw [abs_of_nonneg (pow_nonneg hd.le 5)]
    nlinarith only [triangle,s0,s1,s3,s4,s5,sb]
  exact le_of_mul_le_mul_left main (pow_pos hd 5)

theorem close_of_root {h m : ℤ} (hlo : start ≤ h) (hhi : h ≤ cutoff)
    (hm : 0 < m) (hmh : h ≤ m+3) (root : curve h m = 0) : parameters.Close h m := by
  have hh : 1000 ≤ h := hlo
  have hp : (0 : ℝ) < h := by exact_mod_cast (show 0 < h by omega)
  have hd : 0 < (parameters.denominator : ℝ) := by norm_num [parameters]
  let t : ℝ := 1/(h : ℝ)
  let x : ℝ := (m : ℝ)/h
  have ht : 0 ≤ t := by dsimp [t]; positivity
  have ht' : t ≤ 1/1000 := by
    have hh' : (1000 : ℝ) ≤ h := by exact_mod_cast hh
    exact one_div_le_one_div_of_le (by norm_num) hh'
  have hbt : (1 : ℝ) ≤ (cutoff : ℝ)*t := by
    dsimp [t]
    rw [mul_one_div]
    exact (le_div_iff₀ hp).mpr (by rw [one_mul]; exact_mod_cast hhi)
  have hx : 13 ≤ x := (normalized_bounds hh hm hmh root).1
  have hy : 13 ≤ approx t := by
    unfold approx
    apply (le_div_iff₀ hd).mpr
    have hpos : (0 : ℝ) ≤ parameters.intercept := by norm_num [parameters]
    have hsize : 13*(parameters.denominator : ℝ) ≤ parameters.slope := by norm_num [parameters]
    exact hsize.trans (le_add_of_nonneg_right (mul_nonneg hpos ht))
  have hsep := scaled_abs_separation ht ht' hx hy (scaled_root (by omega) root)
  have hsmall := residual_bound ht ht' hbt
  have habs : |x - approx t| ≤ (parameters.tolerance : ℝ)*t^2 := by
    linarith only [hsep,hsmall]
  have rescale :
      (parameters.denominator : ℝ)*(h : ℝ)*(x-approx t) =
        (parameters.denominator : ℝ)*m - (parameters.slope : ℝ)*h - parameters.intercept := by
    unfold approx x t
    field_simp [hp.ne',hd.ne']
    ring
  have result : (h : ℝ) * |(parameters.denominator : ℝ)*m -
      (parameters.slope : ℝ)*h - parameters.intercept| ≤
      (parameters.tolerance : ℝ)*(parameters.denominator : ℝ) := by
    rw [← rescale, abs_mul, abs_of_nonneg (mul_nonneg hd.le hp.le)]
    calc
      _ = ((parameters.denominator : ℝ)*(h : ℝ)^2) * |x - approx t| := by ring
      _ ≤ ((parameters.denominator : ℝ)*(h : ℝ)^2) *
          ((parameters.tolerance : ℝ)*t^2) :=
        mul_le_mul_of_nonneg_left habs (mul_nonneg hd.le (sq_nonneg _))
      _ = _ := by dsimp [t]; field_simp [hp.ne']
  exact_mod_cast result

end Approx
end PascalSpanFive
