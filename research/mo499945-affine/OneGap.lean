import Mathlib.Analysis.Calculus.LocalExtr.Polynomial
import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Tactic.Ring

namespace CompositionSlopes
open Polynomial

private theorem rolleStep (p : ℝ[X]) (full : p.roots.toFinset.card = p.natDegree)
    (pos : 0 < p.natDegree) :
    p.derivative.roots.toFinset.card = p.derivative.natDegree ∧
      Disjoint p.roots.toFinset p.derivative.roots.toFinset := by
  have h := p.card_roots_toFinset_le_card_roots_derivative_sdiff_roots_succ
  have b := (Multiset.toFinset_card_le p.derivative.roots).trans
    (Polynomial.card_roots' p.derivative)
  have c := Finset.card_sdiff_add_card_inter p.derivative.roots.toFinset p.roots.toFinset
  rw [full] at h
  rw [Polynomial.natDegree_derivative] at b ⊢
  constructor
  · omega
  · rw [Finset.disjoint_iff_inter_eq_empty, Finset.inter_comm, ← Finset.card_eq_zero]
    omega

/-- In a real polynomial with distinct real roots accounting for its whole degree,
two successive coefficients below or at the leading term cannot both vanish. -/
theorem no_consecutive_zero (p : ℝ[X]) (full : p.roots.toFinset.card = p.natDegree)
    (i : ℕ) (hi : i < p.natDegree) : ¬ (p.coeff i = 0 ∧ p.coeff (i+1) = 0) := by
  induction i generalizing p with
  | zero =>
    intro ⟨h0,h1⟩
    have disj := (rolleStep p full hi).2
    have hp : p ≠ 0 := by intro he; simp [he] at hi
    have hd : p.derivative ≠ 0 := by
      intro he
      have hh := Polynomial.eq_C_of_derivative_eq_zero he
      have hd' := congrArg Polynomial.natDegree hh
      simp at hd'
      omega
    have hmem : (0 : ℝ) ∈ p.roots.toFinset := by
      simpa [Polynomial.mem_roots hp, Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero] using h0
    have hmem' : (0 : ℝ) ∈ p.derivative.roots.toFinset := by
      simpa [Polynomial.mem_roots hd, Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero, Polynomial.coeff_derivative] using h1
    exact Finset.disjoint_left.mp disj hmem hmem'
  | succ i ih =>
    intro ⟨h0,h1⟩
    apply ih p.derivative (rolleStep p full (by omega)).1
      (by rw [Polynomial.natDegree_derivative]; omega)
    simp [Polynomial.coeff_derivative,h0,h1]

#print axioms no_consecutive_zero
end CompositionSlopes
