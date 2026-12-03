import CycleData
import OMAStatements.S_oeis_a346136

namespace A346136Counterexample

open Function
open OMA.S_oeis_a346136 (step prime)
open A339991.Cycle (p q pPrime qPrime pSkip qSkip pEdge qEdge)

private def Segment (x e m : ℕ) : Prop :=
  ∃ i < e, m = (x^2-1)/2^i

private def Region (m : ℕ) : Prop :=
  m = p ∨ m = q ∨ Segment p 2086 m ∨ Segment q 4815 m

private theorem lower {x e m y : ℕ} (h : Segment x e m)
    (edge : (x^2-1)/2^e = y) : y ≤ m := by
  obtain ⟨i,hi,rfl⟩ := h
  rw [← edge]
  exact Nat.div_le_div_left (Nat.pow_le_pow_right (by decide) hi.le) (by positivity)

private theorem segment_step {x e m y : ℕ} (h : Segment x e m)
    (edge : (x^2-1)/2^e = y) (hy : 2 < y)
    (skip : ∀ i < e, ¬ (((x^2-1)/2^i).Prime ∧ Odd ((x^2-1)/2^i))) :
    step m = y ∨ Segment x e (step m) := by
  have hm := lower h edge
  obtain ⟨i,hi,rfl⟩ := h
  have hp : ¬ ((x^2-1)/2^i).Prime := by
    intro hp
    exact skip i hi ⟨hp, hp.odd_of_ne_two (by omega)⟩
  have hh : step ((x^2-1)/2^i) = (x^2-1)/2^(i+1) := by
    rw [step, if_neg hp, Nat.div_div_eq_div_mul, pow_succ 2 i]
  by_cases hend : i+1 = e
  · exact Or.inl (hh.trans (by rw [hend, edge]))
  · exact Or.inr ⟨i+1, by omega, hh⟩

private theorem p_large : 2 < p := by decide +kernel
private theorem q_large : 2 < q := by decide +kernel

private theorem above_two {m : ℕ} (hm : Region m) : 2 < m := by
  rcases hm with rfl | rfl | h | h
  · exact p_large
  · exact q_large
  · exact lt_of_lt_of_le q_large (lower h pEdge)
  · exact lt_of_lt_of_le p_large (lower h qEdge)

private theorem closed {m : ℕ} (hm : Region m) : Region (step m) := by
  rcases hm with rfl | rfl | h | h
  · refine Or.inr (Or.inr (Or.inl ⟨0, by decide, ?_⟩))
    rw [step, if_pos pPrime, pow_zero, Nat.div_one, pow_two]
  · refine Or.inr (Or.inr (Or.inr ⟨0, by decide, ?_⟩))
    rw [step, if_pos qPrime, pow_zero, Nat.div_one, pow_two]
  · rcases segment_step h pEdge q_large pSkip with he | hs
    · exact Or.inr (Or.inl he)
    · exact Or.inr (Or.inr (Or.inl hs))
  · rcases segment_step h qEdge p_large qSkip with he | hs
    · exact Or.inl he
    · exact Or.inr (Or.inr (Or.inr hs))

theorem trapped (k : ℕ) : Region (step^[k] p) := by
  induction k with
  | zero => exact Or.inl rfl
  | succ k ih =>
    rw [iterate_succ_apply']
    exact closed ih

private theorem not_total {v : ℕ} (hv : v.Prime) (bad : ∀ k, 2 < step^[k] v) :
    ¬ (type_of% @OMA.S_oeis_a346136.main) := by
  intro total
  obtain ⟨k,hk⟩ := total (Nat.count Nat.Prime v + 1) (Nat.succ_le_succ (Nat.zero_le _))
  have hn : prime (Nat.count Nat.Prime v + 1) = v := by
    change Nat.nth Nat.Prime (Nat.count Nat.Prime v + 1 - 1) = v
    rw [Nat.add_sub_cancel]
    exact Nat.nth_count hv
  rw [hn] at hk
  exact (not_le_of_gt (bad k)) hk

theorem refutation : ¬ (type_of% @OMA.S_oeis_a346136.main) :=
  not_total pPrime (fun k => above_two (trapped k))

end A346136Counterexample
