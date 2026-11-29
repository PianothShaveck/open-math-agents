module

public import Window
public import Std.Sat.CNF.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Push

@[expose] public section

/-! The clause encoding forbidding 5-term arithmetic progressions. -/

namespace Erdos142Kernel

open Finset Std.Sat
def ap5Clauses (N : Nat) : List (CNF.Clause Nat) :=
  (List.range (N / 4)).flatMap fun d0 =>
    let d := d0 + 1
    (List.range (N - 4 * d)).map fun a0 =>
      [(a0, false), (a0 + d, false), (a0 + 2 * d, false), (a0 + 3 * d, false), (a0 + 4 * d, false)]

theorem ap5Clauses_eval_true (N : Nat) (S : Finset ℕ) (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (env : Nat → Bool) (henv : ∀ i < N, env i = decide (i + 1 ∈ S)) :
    ∀ c ∈ ap5Clauses N, c.eval env = true := by
  intro c hc
  simp only [ap5Clauses, List.mem_flatMap, List.mem_range, List.mem_map] at hc
  rcases hc with ⟨d0, hd0, a0, ha0, rfl⟩
  have hnot := five_forbidden S free (a0 + 1) (d0 + 1) (by omega)
  have h0 : a0 < N := by omega
  have h1 : a0 + (d0 + 1) < N := by omega
  have h2 : a0 + 2 * (d0 + 1) < N := by omega
  have h3 : a0 + 3 * (d0 + 1) < N := by omega
  have h4 : a0 + 4 * (d0 + 1) < N := by omega
  simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, Bool.or_eq_true,
    beq_false, Bool.not_eq_true']
  rw [henv _ h0, henv _ h1, henv _ h2, henv _ h3, henv _ h4]
  simp only [decide_eq_false_iff_not]
  by_contra h
  push Not at h
  apply hnot
  intro j
  fin_cases j
  · simpa using h.1
  · convert h.2.1 using 1; simp; omega
  · convert h.2.2.1 using 1; simp; omega
  · convert h.2.2.2.1 using 1; simp; omega
  · convert h.2.2.2.2 using 1; simp; omega

end Erdos142Kernel

#print axioms Erdos142Kernel.ap5Clauses_eval_true
