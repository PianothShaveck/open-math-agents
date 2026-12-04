import Uniqueness

namespace A271775.Multiplicity

open OrderedFourSquares

abbrev Quad := ℕ × ℕ × ℕ × ℕ

/-- The four coordinates counted by the written definition of A271775. -/
def Written (n : ℕ) :=
  {q : Quad // let (x,y,z,w) := q
    x^2+y^2+z^2+w^2=n ∧ y≤x ∧ z≤y ∧ z≤w ∧ IsSquare (x-y)}

private def forgetRoot {n : ℕ} (a : Rep n) : Written n :=
  ⟨(a.x,a.y,a.z,a.w),a.norm_eq,by have := a.gap_eq; omega,a.zy,a.zw,
    ⟨a.d,by have h := a.gap_eq; rw [pow_two] at h; omega⟩⟩

private theorem forget_injective {n : ℕ} : Function.Injective (@forgetRoot n) := by
  intro a b h
  have hx := congrArg (fun q : Written n => q.val.1) h
  have hy := congrArg (fun q : Written n => q.val.2.1) h
  have hz := congrArg (fun q : Written n => q.val.2.2.1) h
  have hw := congrArg (fun q : Written n => q.val.2.2.2) h
  change a.x = b.x at hx
  change a.y = b.y at hy
  change a.z = b.z at hz
  change a.w = b.w at hw
  have he : a.d^2 = b.d^2 := by have := a.gap_eq; have := b.gap_eq; omega
  have hd : a.d = b.d := by
    by_contra hn
    rcases lt_or_gt_of_ne hn with ha|hb
    · exact (ne_of_lt (Nat.pow_lt_pow_left ha (by decide : 2 ≠ 0))) he
    · exact (ne_of_lt (Nat.pow_lt_pow_left hb (by decide : 2 ≠ 0))) he.symm
  exact Rep.ext hx hy hz hw hd

private theorem forget_surjective {n : ℕ} : Function.Surjective (@forgetRoot n) := by
  rintro ⟨⟨x,y,z,w⟩,hs,hy,hzy,hzw,⟨d,hd⟩⟩
  refine ⟨⟨x,y,z,w,d,hs,?_,hzy,hzw⟩,Subtype.ext rfl⟩
  rw [pow_two]
  omega

theorem written_card (n : ℕ) : Nat.card (Rep n) = Nat.card (Written n) :=
  Nat.card_congr (Equiv.ofBijective forgetRoot ⟨forget_injective,forget_surjective⟩)

#print axioms written_card

end A271775.Multiplicity
