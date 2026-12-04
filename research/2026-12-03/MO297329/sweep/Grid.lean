import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic

namespace CyclotomicSupport

/-- Finite coordinate grids, allowing a different cardinality in every coordinate. -/
def Grid : List ℕ → Type
  | [] => Unit
  | q::qs => Fin q × Grid qs

instance gridFintype : (l : List ℕ) → Fintype (Grid l)
  | [] => inferInstanceAs (Fintype Unit)
  | q::qs => letI := gridFintype qs; inferInstanceAs (Fintype (Fin q × Grid qs))

def Balanced : (l : List ℕ) → (Grid l → ℤ) → Prop
  | [],_ => True
  | q::qs,f => (∀ v : Grid qs, ∑ i : Fin q, f (i,v) = 0) ∧
                   ∀ i : Fin q, Balanced qs (fun v => f (i,v))

def weight {l : List ℕ} (f : Grid l → ℤ) : ℕ := ∑ x, if f x=0 then 0 else 1

theorem fiber_weight {q : ℕ} {qs : List ℕ} (f : Grid (q::qs) → ℤ) :
    weight f = ∑ i : Fin q, weight (l:=qs) (fun v => f (i,v)) := by
  unfold weight
  exact Fintype.sum_prod_type _

/-- A nonzero array of vanishing line sums has at least 2^dimension nonzero entries. -/
theorem balanced_weight (l : List ℕ) (f : Grid l → ℤ)
    (h : Balanced l f) (hn : ∃ x, f x≠0) : 2^l.length ≤ weight f := by
  classical
  induction l with
  | nil =>
      obtain ⟨x,hx⟩ := hn
      cases x
      change 1 ≤ ∑ v : Unit, if f v=0 then 0 else 1
      simpa [hx]
  | cons q qs ih =>
      obtain ⟨⟨i,v⟩,hi⟩ := hn
      obtain ⟨hline,hslice⟩ := h
      have hj : ∃ j : Fin q, j ≠ i ∧ f (j,v) ≠ 0 := by
        by_contra! hc
        have hsum : ∑ j : Fin q, f (j,v) = f (i,v) := by
          apply Finset.sum_eq_single i
          · intro j _ hji
            exact hc j hji
          · simp
        exact hi (hsum.symm.trans (hline v))
      obtain ⟨j,hji,hj⟩ := hj
      let g := fun k : Fin q => weight (l:=qs) (fun w => f (k,w))
      have h₁ : 2^qs.length ≤ g i := ih _ (hslice i) ⟨v,hi⟩
      have h₂ : 2^qs.length ≤ g j := ih _ (hslice j) ⟨v,hj⟩
      rw [fiber_weight]
      change 2^(qs.length+1) ≤ ∑ k, g k
      have hp : g i + g j ≤ ∑ k, g k := by
        have hh : ({i,j} : Finset (Fin q)) ⊆ Finset.univ := Finset.subset_univ _
        have hh' := Finset.sum_le_sum_of_subset_of_nonneg (f:=g) hh (by intros; omega)
        simpa [hji.symm] using hh'
      rw [pow_succ]
      omega

#print axioms balanced_weight

end CyclotomicSupport
