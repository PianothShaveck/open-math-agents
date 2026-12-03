import RungeTailSeries
import RungeTailElimination

namespace PascalSpanFive
namespace Tail

open Sieve Poly

private theorem quotient_bound {t x : ℝ} (ht : 0 ≤ t) (ht' : t ≤ (↑(1/1000 : ℚ) : ℝ))
    (hx : 13 ≤ x) (root : scaled t x = 0) : |quotient t x| ≤ t^11*(discrepancyBound : ℝ) := by
  let a := eval t smallRoot
  have ha : |a| ≤ 2 :=
    (eval_abs_le ht ht' smallRoot).trans (by exact_mod_cast smallRoot_bound)
  have hxa : 1 ≤ x-a := by
    have := (abs_le.mp ha).2
    linarith
  have ident := quotient_identity t x
  change scaled t x - scaled t a = (x-a)*quotient t x at ident
  rw [root,zero_sub] at ident
  have measured : |(x-a)*quotient t x| = t^11 * |eval t discrepancy| := by
    rw [← ident, abs_neg, show scaled t a = t^11*eval t discrepancy from root_series t,
      abs_mul, abs_of_nonneg (pow_nonneg ht _)]
  calc
    _ = 1*|quotient t x| := by ring
    _ ≤ (x-a)*|quotient t x| := mul_le_mul_of_nonneg_right hxa (abs_nonneg _)
    _ = t^11 * |eval t discrepancy| := by rwa [abs_mul, abs_of_nonneg (by linarith)] at measured
    _ ≤ _ := mul_le_mul_of_nonneg_left
      ((eval_abs_le ht ht' discrepancy).trans (by exact_mod_cast discrepancy_bound))
      (pow_nonneg ht _)

private theorem remainder_bound {t x : ℝ} (ht : 0 ≤ t) (ht' : t ≤ (↑(1/1000 : ℚ) : ℝ))
    (hx : 0 ≤ x) (hx' : x ≤ 16) :
    |eval t rem0 + eval t rem1*x + eval t rem2*x^2 + eval t rem3*x^3| ≤
      (remBound0 : ℝ) + 16*(remBound1 : ℝ) + 16^2*(remBound2 : ℝ) + 16^3*(remBound3 : ℝ) := by
  have e0 : |eval t rem0| ≤ (remBound0 : ℝ) :=
    (eval_abs_le ht ht' rem0).trans (by exact_mod_cast rem0_bound)
  have e1 : |eval t rem1| ≤ (remBound1 : ℝ) :=
    (eval_abs_le ht ht' rem1).trans (by exact_mod_cast rem1_bound)
  have e2 : |eval t rem2| ≤ (remBound2 : ℝ) :=
    (eval_abs_le ht ht' rem2).trans (by exact_mod_cast rem2_bound)
  have e3 : |eval t rem3| ≤ (remBound3 : ℝ) :=
    (eval_abs_le ht ht' rem3).trans (by exact_mod_cast rem3_bound)
  have m1 := mul_le_mul e1 hx' hx ((abs_nonneg _).trans e1)
  have m2 := mul_le_mul e2 (pow_le_pow_left₀ hx hx' 2) (sq_nonneg _)
    ((abs_nonneg _).trans e2)
  have m3 := mul_le_mul e3 (pow_le_pow_left₀ hx hx' 3) (pow_nonneg hx _)
    ((abs_nonneg _).trans e3)
  have triangle :
      |eval t rem0 + eval t rem1*x + eval t rem2*x^2 + eval t rem3*x^3| ≤
        |eval t rem0| + |eval t rem1*x| + |eval t rem2*x^2| + |eval t rem3*x^3| := by
    linarith only [abs_add_le (eval t rem0) (eval t rem1*x),
      abs_add_le (eval t rem0+eval t rem1*x) (eval t rem2*x^2),
      abs_add_le (eval t rem0+eval t rem1*x+eval t rem2*x^2) (eval t rem3*x^3)]
  simp only [abs_mul,abs_pow,abs_of_nonneg hx] at triangle
  nlinarith only [triangle,e0,m1,m2,m3]

private theorem homogeneous_bound {t x : ℝ} (ht : 0 ≤ t) (ht' : t ≤ (↑(1/1000 : ℚ) : ℝ))
    (hx : 13 ≤ x) (hx' : x ≤ 16) (root : scaled t x = 0) :
    |homogeneous 10 t x auxTerms| ≤ (cutoff : ℝ)*t^11 := by
  let A := eval t multiplier
  let Q := quotient t x
  let R := eval t rem0 + eval t rem1*x + eval t rem2*x^2 + eval t rem3*x^3
  have hident : homogeneous 10 t x auxTerms = A*Q+t^11*R := remainder_identity t x
  rw [hident]
  have hA : |A| ≤ (mulBound : ℝ) :=
    (eval_abs_le ht ht' multiplier).trans (by exact_mod_cast multiplier_bound)
  have hQ : |Q| ≤ t^11*(discrepancyBound : ℝ) := quotient_bound ht ht' hx root
  have hR : |R| ≤ (remBound0 : ℝ)+16*(remBound1 : ℝ)+16^2*(remBound2 : ℝ)+16^3*(remBound3 : ℝ) :=
    remainder_bound ht ht' (by linarith) hx'
  have hb : (mulBound : ℝ)*(discrepancyBound : ℝ)+(remBound0 : ℝ)+16*(remBound1 : ℝ)+
      16^2*(remBound2 : ℝ)+16^3*(remBound3 : ℝ) ≤ cutoff := by exact_mod_cast budget
  have htp : 0 ≤ t^11 := pow_nonneg ht _
  have mAQ := mul_le_mul hA hQ (abs_nonneg _) ((abs_nonneg _).trans hA)
  have mR := mul_le_mul_of_nonneg_left hR htp
  have d := abs_add_le (A*Q) (t^11*R)
  rw [abs_mul A, abs_mul (t^11), abs_of_nonneg htp] at d
  have final := mul_le_mul_of_nonneg_right hb htp
  nlinarith only [d,mAQ,mR,final]

theorem reject_tail {h m : ℤ} (hh : cutoff < h) (hm : 0 < m) (hmh : h ≤ m+3) :
    curve h m ≠ 0 := by
  intro root
  have hCut : (1000 : ℤ) ≤ cutoff := by decide
  have hbig := hCut.trans hh.le
  have hp : (0 : ℝ) < h := by exact_mod_cast (show 0 < h by omega)
  let t : ℝ := 1/(h : ℝ)
  let x : ℝ := (m : ℝ)/h
  have ht : 0 < t := by dsimp [t]; positivity
  have ht' : t ≤ (↑(1/1000 : ℚ) : ℝ) := by
    have hB : (1000 : ℝ) ≤ h := by exact_mod_cast hbig
    simpa [t] using one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 1000) hB
  have ⟨hl,hu⟩ : 13 ≤ x ∧ x ≤ 16 := normalized_bounds hbig hm hmh root
  have hroot : scaled t x = 0 := scaled_root (by omega) root
  have scaled := homogeneous_bound ht.le ht' hl hu hroot
  have inv : (h : ℝ)*t=1 := by dsimp [t]; field_simp [hp.ne']
  have hscale := scale_eval (h := h) (m := m) (degree := 10) (ms := auxTerms) inv
    (fun u hu => of_decide_eq_true (List.all_eq_true.mp aux_degree u hu))
  have mscale : (m : ℝ)*t = x := by dsimp [x,t]; rw [mul_one_div]
  rw [mscale] at hscale
  change t^10*(aux h m : ℝ) = _ at hscale
  rw [← hscale,abs_mul,abs_of_nonneg (pow_nonneg ht.le 10)] at scaled
  have small : |(aux h m : ℝ)| ≤ (cutoff : ℝ)*t := by
    apply le_of_mul_le_mul_left _ (pow_pos ht 10)
    calc
      _ ≤ (cutoff : ℝ)*t^11 := scaled
      _ = _ := by ring
  have one : (cutoff : ℝ)*t < 1 := by
    dsimp [t]
    rw [mul_one_div]
    apply (div_lt_iff₀ hp).mpr
    rw [one_mul]
    exact_mod_cast hh
  have abs_zero : |aux h m| < (1 : ℤ) := by exact_mod_cast small.trans_lt one
  have ⟨lo,hi⟩ := abs_lt.mp abs_zero
  have aus : aux h m = 0 := by omega
  have eq := bezout h m
  rw [root,aus,mul_zero,mul_zero,zero_add] at eq
  exact (ne_of_lt (res_pos hh.le)) eq

end Tail
end PascalSpanFive
