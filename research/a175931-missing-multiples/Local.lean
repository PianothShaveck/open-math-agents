import Mathlib

/-! Four forbidden residues cannot rule out a target on any prime field of size at least five. -/
namespace SequenceBridge
open Finset

theorem avoids_four {F : Type*} [Field F] [Fintype F] (size : 4 < Fintype.card F)
    (m h : F) : ∃ x : F, x ≠ h ∧ x ≠ -h ∧ m-x ≠ h ∧ m-x ≠ -h := by
  classical
  let bad : Finset F := {h,-h,m-h,m+h}
  have lt : bad.card < (univ : Finset F).card := by
    rw [card_univ]
    exact lt_of_le_of_lt card_le_four size
  have ex : ∃ x : F, x ∉ bad := by
    by_contra! hb
    have eq : bad = univ := eq_univ_of_forall hb
    rw [eq] at lt
    exact (lt_irrefl _ lt)
  obtain ⟨x,hx⟩ := ex
  simp [bad] at hx
  exact ⟨x,hx.1,hx.2.1,fun e => hx.2.2.1 (by linear_combination -e),
    fun e => hx.2.2.2 (by linear_combination -e)⟩

theorem four_forms {p : ℕ} [Fact p.Prime] (hp : 5 ≤ p) (m : ZMod p) :
    ∃ x : ZMod p, 6*x ≠ 1 ∧ 6*x ≠ -1 ∧ 6*(m-x) ≠ 1 ∧ 6*(m-x) ≠ -1 := by
  have h6 : (6 : ZMod p) ≠ 0 := by
    intro eq
    have hd := (ZMod.natCast_eq_zero_iff 6 p).mp (by simpa using eq)
    have divs := Nat.le_of_dvd (by decide : 0 < 6) hd
    have prime : p.Prime := Fact.out
    interval_cases p <;> norm_num at *
  have hs : 4 < Fintype.card (ZMod p) := by rw [ZMod.card]; omega
  obtain ⟨x,a,b,c,d⟩ := avoids_four hs m (6:ZMod p)⁻¹
  have impl (z : ZMod p) (ne : z ≠ (6:ZMod p)⁻¹) (neg : z ≠ -(6:ZMod p)⁻¹) :
      6*z ≠ 1 ∧ 6*z ≠ -1 := by
    constructor
    · intro eq; apply ne; field_simp; linear_combination eq
    · intro eq; apply neg; field_simp; linear_combination eq
  exact ⟨x,(impl x a b).1,(impl x a b).2,(impl _ c d).1,(impl _ c d).2⟩

end SequenceBridge
#print axioms SequenceBridge.four_forms
