import RungeCurveDef
import Mathlib.Algebra.Order.Ring.Abs

/-! An integer checker for the interval sieve. The supplied slope and
intercept are rational numbers with a common denominator. -/

namespace PascalSpanFive
namespace Sieve

structure Parameters where
  denominator : ℤ
  slope : ℤ
  intercept : ℤ
  tolerance : ℤ

def Parameters.Close (a : Parameters) (h m : ℤ) : Prop :=
  h * |a.denominator * m - a.slope * h - a.intercept| ≤ a.tolerance * a.denominator

structure Row where
  lower : ℤ
  upper : ℤ
  p : ℤ
  q : ℤ
  inverse : ℤ
  cofactor : ℤ
  left : ℤ
  right : ℤ

def Row.width (s : Row) (a : Parameters) : ℤ :=
  a.tolerance * a.denominator * s.q +
    s.lower * s.upper * |s.q * a.slope - s.p * a.denominator|

def Row.Valid (s : Row) (a : Parameters) : Prop :=
  0 < s.lower ∧ s.lower ≤ s.upper ∧ 0 < s.q ∧
    s.p * s.inverse + s.q * s.cofactor = 1 ∧
    s.lower * (a.denominator * (s.left - 1) - s.q * a.intercept) < -s.width a ∧
    s.width a < s.lower * (a.denominator * (s.right + 1) - s.q * a.intercept)

instance (s : Row) (a : Parameters) : Decidable (s.Valid a) := by
  unfold Row.Valid
  infer_instance

def Row.first (s : Row) (e : ℤ) : ℤ :=
  s.lower + (-s.inverse * e - s.lower) % s.q

def Row.range (s : Row) : List ℕ :=
  List.range (s.right - s.left + 1).toNat

def Row.column (s : Row) (e : ℤ) : List ℕ :=
  List.range ((s.upper - s.first e) / s.q + 1).toNat

def Row.candidate (s : Row) (e : ℤ) (k : ℕ) : ℤ × ℤ :=
  let h := s.first e + s.q * k
  (h, (s.p * h + e) / s.q)

def Row.check (s : Row) : Bool :=
  s.range.all fun i =>
    let e := s.left + (i : ℤ)
    (s.column e).all fun k =>
      let candidate := s.candidate e k
      decide (curve candidate.1 candidate.2 ≠ 0)

structure Batch (a : Parameters) where
  rows : List Row
  checked : (rows.all fun s => decide (s.Valid a) && s.check) = true

def partition (start finish : ℤ) : List Row → Bool
  | [] => decide (start = finish + 1)
  | s :: ss => decide (s.lower = start ∧ s.lower ≤ s.upper) &&
      partition (s.upper + 1) finish ss

end Sieve
end PascalSpanFive
