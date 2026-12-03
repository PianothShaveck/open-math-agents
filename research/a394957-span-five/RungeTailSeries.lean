import RungeTailData
import RungePoly
import RungeScaled

namespace PascalSpanFive
namespace Tail

open Poly

noncomputable def quotient (t x : ℝ) : ℝ :=
  x^4 + eval t q3*x^3 + eval t q2*x^2 + eval t q1*x + eval t q0

private theorem expansion (t x : ℝ) :
    scaled t x = eval t f0 + x*(eval t f1+x*(eval t f2+x*(eval t f3+x*(eval t f4+x)))) := by
  norm_num [scaled,f0,f1,f2,f3,f4,eval]
  ring

theorem root_series (t : ℝ) :
    scaled t (eval t smallRoot) = t^11 * eval t discrepancy := by
  rw [← eval_shift, ← series_root, expansion]
  simp only [substituted,q0,q1,q2,q3,eval_add,eval_mul]

theorem quotient_identity (t x : ℝ) :
    scaled t x - scaled t (eval t smallRoot) = (x - eval t smallRoot)*quotient t x := by
  rw [expansion t x, expansion t (eval t smallRoot)]
  simp only [quotient,q0,q1,q2,q3,eval_add,eval_mul]
  ring

private theorem homog_eq (t x : ℝ) :
    homogeneous 10 t x auxTerms = eval t multiplier*x^4 +
      eval t p3*x^3 + eval t p2*x^2 + eval t p1*x + eval t p0 := by
  norm_num [homogeneous,auxTerms,eval,multiplier,p0,p1,p2,p3]
  ring

theorem remainder_identity (t x : ℝ) :
    homogeneous 10 t x auxTerms =
      eval t multiplier*quotient t x +
      t^11*(eval t rem0 + eval t rem1*x + eval t rem2*x^2 + eval t rem3*x^3) := by
  have e0 : eval t p0 - eval t multiplier*eval t q0 = t^11*eval t rem0 := by
    rw [← eval_mul, ← eval_sub, series_rem0,eval_shift]
  have e1 : eval t p1 - eval t multiplier*eval t q1 = t^11*eval t rem1 := by
    rw [← eval_mul, ← eval_sub, series_rem1,eval_shift]
  have e2 : eval t p2 - eval t multiplier*eval t q2 = t^11*eval t rem2 := by
    rw [← eval_mul, ← eval_sub, series_rem2,eval_shift]
  have e3 : eval t p3 - eval t multiplier*eval t q3 = t^11*eval t rem3 := by
    rw [← eval_mul, ← eval_sub, series_rem3,eval_shift]
  rw [homog_eq,quotient]
  linear_combination e0+x*e1+x^2*e2+x^3*e3

end Tail
end PascalSpanFive
