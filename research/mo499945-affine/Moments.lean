import OneGap

open Polynomial Finset
namespace CompositionSlopes

private theorem collapse (s : Finset ℝ) (w : ℝ → ℝ) (r m : ℕ) (hm : m ≤ r)
    (zero : ∀ j ≤ r, j ≠ m → ∑ x ∈ s, w x*x^j = 0)
    (f : ℝ[X]) (hf : f.natDegree ≤ r) :
    ∑ x ∈ s, w x * f.eval x = f.coeff m * ∑ x ∈ s, w x*x^m := by
  classical
  simp_rw [Polynomial.eval_eq_sum_range' (n := r+1) (by omega : f.natDegree < r+1),
    Finset.mul_sum]
  rw [Finset.sum_comm]
  calc
    _ = ∑ j ∈ range (r+1), f.coeff j * ∑ x ∈ s, w x*x^j := by
      apply sum_congr rfl
      intro j _
      rw [mul_sum]
      apply sum_congr rfl
      intros
      ring
    _ = f.coeff m * ∑ x ∈ s, w x*x^m := Finset.sum_eq_single m (by
      intro j hj hjm
      rw [zero j (by simpa using hj) hjm, mul_zero]) (by simp [hm])
    _ = _ := Finset.mul_sum ..

/-- Real nonzero distinct slopes are separated by moments 0 through |s|+1
even after any one moment is omitted. -/
theorem one_gap_moments (s : Finset ℝ) (w : ℝ → ℝ) (nz : 0 ∉ s)
    (m : ℕ) (hm : m ≤ s.card+1)
    (zero : ∀ j ≤ s.card+1, j ≠ m → ∑ x ∈ s, w x*x^j = 0) :
    ∀ x ∈ s, w x = 0 := by
  classical
  let g : ℝ[X] := Lagrange.nodal s id
  have dg : g.natDegree = s.card := Lagrange.natDegree_nodal ..
  have ge (x : ℝ) (hx : x ∈ s) : g.eval x = 0 :=
    Lagrange.eval_nodal_at_node (v := id) hx
  have mons : g.Monic := Lagrange.nodal_monic ..
  have full : g.roots.toFinset.card = g.natDegree := by
    apply le_antisymm ((Multiset.toFinset_card_le _).trans (Polynomial.card_roots' _))
    rw [dg]
    apply Finset.card_le_card
    intro x hx
    simpa [Polynomial.mem_roots mons.ne_zero, Polynomial.IsRoot] using ge x hx
  have moment : ∑ x ∈ s, w x*x^m = 0 := by
    by_contra hn
    have force (f : ℝ[X]) (hf : f.natDegree ≤ s.card+1)
        (he : ∀ x ∈ s, f.eval x = 0) : f.coeff m = 0 := by
      have h := collapse s w _ m hm zero f hf
      rw [sum_eq_zero (fun x hx => by rw [he x hx,mul_zero])] at h
      exact (mul_eq_zero.mp h.symm).resolve_right hn
    have g0 := force g (by omega) ge
    have g1 := force (g*X) ((Polynomial.natDegree_mul_le ..).trans (by simp [dg]))
      (by intros x hx; simp [ge x hx])
    cases m with
    | zero =>
      have mem : (0 : ℝ) ∈ g.roots := (Polynomial.mem_roots mons.ne_zero).mpr (by
        simpa [Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero] using g0)
      have ev := (Polynomial.mem_roots mons.ne_zero).mp mem
      exact (Lagrange.eval_nodal_not_at_node (v := id) (x := (0 : ℝ)) (by grind)) ev
    | succ i =>
      rw [Polynomial.coeff_mul_X] at g1
      by_cases hi : i < g.natDegree
      · exact no_consecutive_zero g full i hi ⟨g1,g0⟩
      · have he : i = g.natDegree := by omega
        rw [he, ← Polynomial.leadingCoeff] at g1
        exact one_ne_zero (mons.symm.trans g1)
  intro x hx
  let f := Lagrange.basis s id x
  have inj : Set.InjOn (id : ℝ → ℝ) s := fun _ _ _ _ e => e
  have h := collapse s w _ m hm zero f (by
    rw [show f.natDegree = s.card - 1 from Lagrange.natDegree_basis inj hx]; omega)
  rw [moment,mul_zero] at h
  have val := Lagrange.eval_basis_self (s := s) inj hx
  rwa [Finset.sum_eq_single x (by
    intro y hy hyx
    change w y * (Lagrange.basis s id x).eval (id y) = 0
    rw [Lagrange.eval_basis_of_ne hyx.symm hy, mul_zero]) (by simp [hx]),
    show f.eval x = 1 from val, mul_one] at h

#print axioms one_gap_moments
end CompositionSlopes
