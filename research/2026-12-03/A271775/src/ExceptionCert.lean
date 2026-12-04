import Mathlib.Data.Nat.Bitwise

namespace A271775MultiplicityBits

structure TupleCert where
  d : ℕ
  y : ℕ
  z : ℕ
  w : ℕ
  deriving DecidableEq, BEq

def TupleCert.Valid (t : TupleCert) (n : ℕ) : Prop :=
  (t.y+t.d^2)^2+t.y^2+t.z^2+t.w^2 = n ∧ t.z ≤ t.y ∧ t.z ≤ t.w

instance (t : TupleCert) (n : ℕ) : Decidable (t.Valid n) := by
  unfold TupleCert.Valid
  infer_instance

structure TwoCert where
  a : TupleCert
  b : TupleCert

def TwoCert.Valid (t : TwoCert) (n : ℕ) : Prop :=
  t.a.Valid n ∧ t.b.Valid n ∧ t.a ≠ t.b

instance (t : TwoCert) (n : ℕ) : Decidable (t.Valid n) := by
  unfold TwoCert.Valid
  infer_instance

structure ExceptionCert where
  index : ℕ
  odd : TwoCert
  four : TwoCert

def ExceptionCert.Valid (c : ExceptionCert) : Prop :=
  (2*c.index+1 = 3 ∨ 2*c.index+1 = 11 ∨ 2*c.index+1 = 47 ∨
    c.odd.Valid (2*c.index+1)) ∧ c.four.Valid (4*(2*c.index+1))

instance (c : ExceptionCert) : Decidable c.Valid := by
  unfold ExceptionCert.Valid
  infer_instance

end A271775MultiplicityBits
