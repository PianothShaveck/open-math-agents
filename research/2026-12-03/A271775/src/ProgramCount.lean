import Uniqueness

namespace OrderedFourSquares

/-- Constraints implemented by the published Mathematica loops (with all bounds squared). -/
@[ext] structure ProgramRep (n : ℕ) where
  x : ℕ
  y : ℕ
  z : ℕ
  w : ℕ
  d : ℕ
  norm_eq : x^2 + y^2 + z^2 + w^2 = n
  gap_eq : x = y + d^2
  zy : z ≤ y
  window : 4*z^2 ≤ n

/-- Exactly when the two remaining coordinates can be swapped to produce a second loop visit. -/
def Extra {n : ℕ} (a : Rep n) : Prop :=
  a.z < a.w ∧ a.w ≤ a.y ∧ 4*a.w^2 ≤ n

def ProgramRep.normal {n : ℕ} (a : Rep n) : ProgramRep n where
  x := a.x
  y := a.y
  z := a.z
  w := a.w
  d := a.d
  norm_eq := a.norm_eq
  gap_eq := a.gap_eq
  zy := a.zy
  window := by
    have hxy : a.y ≤ a.x := by have := a.gap_eq; omega
    have hx := Nat.pow_le_pow_left (a.zy.trans hxy) 2
    have hy := Nat.pow_le_pow_left a.zy 2
    have hw := Nat.pow_le_pow_left a.zw 2
    have := a.norm_eq
    omega

def ProgramRep.swapped {n : ℕ} (a : {a : Rep n // Extra a}) : ProgramRep n where
  x := a.val.x
  y := a.val.y
  z := a.val.w
  w := a.val.z
  d := a.val.d
  norm_eq := by have := a.val.norm_eq; omega
  gap_eq := a.val.gap_eq
  zy := a.property.2.1
  window := a.property.2.2

def ProgramRep.sort {n : ℕ} (p : ProgramRep n) : Rep n ⊕ {a : Rep n // Extra a} :=
  if h : p.z ≤ p.w then
    .inl ⟨p.x, p.y, p.z, p.w, p.d, p.norm_eq, p.gap_eq, p.zy, h⟩
  else
    .inr ⟨⟨p.x, p.y, p.w, p.z, p.d, by have := p.norm_eq; omega,
              p.gap_eq, (Nat.le_of_lt (Nat.lt_of_not_ge h)).trans p.zy,
              Nat.le_of_lt (Nat.lt_of_not_ge h)⟩,
           Nat.lt_of_not_ge h, p.zy, p.window⟩

/-- The program counts each ordered tuple once, and once more precisely under `Extra`. -/
def programEquiv (n : ℕ) : ProgramRep n ≃ (Rep n ⊕ {a : Rep n // Extra a}) where
  toFun := ProgramRep.sort
  invFun := Sum.elim ProgramRep.normal ProgramRep.swapped
  left_inv p := by
    unfold ProgramRep.sort
    split <;> rfl
  right_inv a := by
    cases a with
    | inl a =>
      change (ProgramRep.normal a).sort = _
      unfold ProgramRep.sort
      rw [dif_pos (show (ProgramRep.normal a).z ≤ (ProgramRep.normal a).w from a.zw)]
      rfl
    | inr a =>
      have h := Nat.not_le.mpr a.property.1
      change (ProgramRep.swapped a).sort = _
      unfold ProgramRep.sort
      rw [dif_neg (show ¬(ProgramRep.swapped a).z ≤ (ProgramRep.swapped a).w from h)]
      rfl

theorem extra_scale_iff {n : ℕ} (a : Rep n) : Extra (scale a) ↔ Extra a := by
  unfold Extra scale
  dsimp only
  rw [mul_pow]
  omega

end OrderedFourSquares

#print axioms OrderedFourSquares.programEquiv
#print axioms OrderedFourSquares.extra_scale_iff
