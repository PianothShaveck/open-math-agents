import RungePolyDef
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace PascalSpanFive
namespace Poly

noncomputable def eval (t : ℝ) : List ℚ → ℝ
  | [] => 0
  | c :: cs => (c : ℝ) + t*eval t cs

theorem eval_abs_le {t : ℝ} {upper : ℚ} (ht : 0 ≤ t) (hu : t ≤ (upper : ℝ))
    (cs : List ℚ) : |eval t cs| ≤ (absEval upper cs : ℝ) := by
  induction cs with
  | nil => simp [eval,absEval]
  | cons c cs ih =>
    simp only [eval,absEval,Rat.cast_add,Rat.cast_mul,Rat.cast_abs]
    calc
      _ ≤ |(c : ℝ)|+|t * eval t cs| := abs_add_le ..
      _ = |(c : ℝ)|+t*|eval t cs| := by rw [abs_mul, abs_of_nonneg ht]
      _ ≤ |(c : ℝ)|+(upper : ℝ)*|eval t cs| :=
        add_le_add le_rfl (mul_le_mul_of_nonneg_right hu (abs_nonneg _))
      _ ≤ _ := add_le_add le_rfl (mul_le_mul_of_nonneg_left ih (ht.trans hu))

theorem eval_add (t : ℝ) (as bs : List ℚ) :
    eval t (add as bs) = eval t as + eval t bs := by
  induction as generalizing bs with
  | nil => simp [eval,add]
  | cons a as ih =>
    cases bs with
    | nil => simp [eval,add]
    | cons b bs => simp only [eval,add,Rat.cast_add,ih]; ring

theorem eval_scale (t : ℝ) (a : ℚ) (cs : List ℚ) : eval t (scale a cs) = (a : ℝ)*eval t cs := by
  induction cs with
  | nil => simp [eval,scale]
  | cons c cs ih =>
    change (↑(a*c) : ℝ)+t*eval t (scale a cs) = (a : ℝ)*((c : ℝ)+t*eval t cs)
    rw [Rat.cast_mul,ih]
    ring

theorem eval_mul (t : ℝ) (as bs : List ℚ) : eval t (mul as bs) = eval t as*eval t bs := by
  induction as with
  | nil => simp [eval,mul]
  | cons a as ih => simp only [mul,eval_add,eval_scale,eval,Rat.cast_zero,ih,zero_add]; ring

theorem eval_sub (t : ℝ) (as bs : List ℚ) : eval t (sub as bs) = eval t as - eval t bs := by
  rw [sub,eval_add,eval_scale]
  norm_num
  ring

theorem eval_shift (t : ℝ) (n : ℕ) (as : List ℚ) :
    eval t (List.replicate n 0 ++ as) = t^n*eval t as := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ,eval,ih,pow_succ]; ring

noncomputable def homogeneous (degree : ℕ) (t x : ℝ) : List Monomial → ℝ
  | [] => 0
  | u :: us => (u.c : ℝ) * t^(degree-u.a-u.b) * x^u.b + homogeneous degree t x us

theorem scale_eval {degree : ℕ} {h m : ℤ} {t : ℝ} (ht : (h : ℝ)*t = 1)
    {ms : List Monomial} (bound : ∀ u ∈ ms, u.a+u.b ≤ degree) :
    t^degree * (integerEval h m ms : ℝ) = homogeneous degree t ((m : ℝ)*t) ms := by
  induction ms with
  | nil => simp [homogeneous,integerEval]
  | cons u us ih =>
    have hab : u.a+u.b ≤ degree := bound u (by simp)
    have hsum : degree = degree-u.a-u.b+u.a+u.b := by omega
    have hpow : t^degree = t^(degree-u.a-u.b)*t^u.a*t^u.b := by
      conv_lhs => rw [hsum]
      rw [pow_add,pow_add]
    have ha : (h : ℝ)^u.a * t^u.a = 1 := by rw [← mul_pow, ht, one_pow]
    simp only [integerEval,homogeneous,Int.cast_add,Int.cast_mul,Int.cast_pow,mul_add]
    rw [ih (fun v hv => bound v (by simp [hv]))]
    congr 1
    rw [hpow, mul_pow]
    calc
      _ = (u.c : ℝ) * t^(degree-u.a-u.b) * ((h : ℝ)^u.a * t^u.a) *
          ((m : ℝ)^u.b*t^u.b) := by ring
      _ = _ := by rw [ha, mul_one]

end Poly
end PascalSpanFive
