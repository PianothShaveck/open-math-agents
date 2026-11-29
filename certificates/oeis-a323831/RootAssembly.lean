import Potential

namespace A323831Finite

open OMA.S_oeis_a323831
open OMA.R_oeis_a323831_R1
open A323831Bridge

def Hits (n : ℕ) : Prop := ∃ t, T^[t] n = 0 ∨ T^[t] n = 1 ∨ T^[t] n = 5

theorem hits_of_iterate {n t : ℕ} (h : Hits (T^[t] n)) : Hits n := by
  obtain ⟨j,hj⟩ := h
  exact ⟨j+t, by simpa only [Function.iterate_add_apply] using hj⟩

theorem fixed_iterate {n : ℕ} (h : fixedDigits n) (t : ℕ) : fixedDigits (T^[t] n) := by
  cases t with
  | zero => exact h
  | succ t => rw [Function.iterate_succ_apply']; exact T_fixedDigits _

/-- Covers need only check the canonical, run-free inputs in the finite interval. -/
theorem full_of_descent (enter : ∀ n, ∃ t, T^[t] n < 10^15)
    (descent : ∀ n, 100 < n → n < 10^15 → fixedDigits n → ∃ t, T^[t] n < n) :
    ∀ n, Hits n := by
  have small : ∀ n, n < 10^15 → fixedDigits n → Hits n := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro hn fixed
      by_cases base : n ≤ 100
      · exact small_convergence n base
      · obtain ⟨t,ht⟩ := descent n (by omega) hn fixed
        exact hits_of_iterate (ih _ ht (lt_trans ht hn) (fixed_iterate fixed t))
  intro n
  obtain ⟨t,ht⟩ := enter (T n)
  have h := hits_of_iterate (small _ ht (fixed_iterate (T_fixedDigits n) t))
  exact hits_of_iterate (n := n) (t := 1) (by simpa using h)

#print axioms full_of_descent

end A323831Finite
