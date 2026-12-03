import CycleData
import OMAStatements.S_oeis_a346063

namespace A346063Counterexample

open Function
open OMA.S_oeis_a346063 (A039634 a prime)
open A339991.Cycle (p q pPrime qPrime pSkip qSkip pEdge qEdge)

private theorem A039634_prefix {n e y : ℕ} (edge : n / 2^e = y)
    (hy : y.Prime) (hy₂ : 2 < y)
    (skip : ∀ i < e, ¬ ((n / 2^i).Prime ∧ Odd (n / 2^i))) :
    A039634 n = y := by
  suffices suffix : ∀ d i, i + d = e → A039634 (n / 2^i) = y by
    simpa only [pow_zero, Nat.div_one] using suffix e 0 (Nat.zero_add e)
  intro d
  induction d with
  | zero =>
    intro i hi
    rw [Nat.add_zero] at hi
    rw [hi, edge, A039634, dif_neg (by omega : ¬ y ≤ 1), if_pos hy]
  | succ d ih =>
    intro i hi
    have hie : i < e := by omega
    have hbound : y ≤ n / 2^i := by
      rw [← edge]
      exact Nat.div_le_div_left (Nat.pow_le_pow_right (by decide) hie.le) (by positivity)
    have hnp : ¬ (n / 2^i).Prime := by
      intro hp
      exact skip i hie ⟨hp, hp.odd_of_ne_two (by omega)⟩
    rw [A039634, dif_neg (by omega : ¬ n / 2^i ≤ 1), if_neg hnp,
      Nat.div_div_eq_div_mul, ← pow_succ]
    exact ih (i + 1) (by omega)

private theorem prime_at_count {x : ℕ} (hx : x.Prime) : prime (Nat.primeCounting x) = x := by
  change Nat.nth Nat.Prime (Nat.count Nat.Prime (x + 1) - 1) = x
  rw [Nat.count_succ, if_pos hx, Nat.add_sub_cancel]
  exact Nat.nth_count hx

private theorem count_gt_one {x : ℕ} (hx : x.Prime) (hx₂ : 2 < x) :
    1 < Nat.primeCounting x := by
  by_contra! h
  have hindex : Nat.primeCounting x - 1 = 0 := by omega
  have hx' := prime_at_count hx
  change Nat.nth Nat.Prime (Nat.primeCounting x - 1) = x at hx'
  have hfirst : Nat.nth Nat.Prime 0 = 2 := by
    have hcount : Nat.count Nat.Prime 2 = 0 := by decide +kernel
    simpa only [hcount] using Nat.nth_count Nat.prime_two
  rw [hindex, hfirst] at hx'
  omega

private theorem index_edge {x e y : ℕ} (hx : x.Prime) (hy : y.Prime) (hy₂ : 2 < y)
    (edge : (x^2-1)/2^e = y)
    (skip : ∀ i < e, ¬ (((x^2-1)/2^i).Prime ∧ Odd ((x^2-1)/2^i))) :
    a (Nat.primeCounting x) = Nat.primeCounting y := by
  rw [a, prime_at_count hx, A039634_prefix edge hy hy₂ skip]

private theorem p_large : 2 < p := by decide +kernel
private theorem q_large : 2 < q := by decide +kernel

theorem p_step : a (Nat.primeCounting p) = Nat.primeCounting q :=
  index_edge pPrime qPrime q_large pEdge pSkip

theorem q_step : a (Nat.primeCounting q) = Nat.primeCounting p :=
  index_edge qPrime pPrime p_large qEdge qSkip

private theorem count_ne {x y : ℕ} (hx : x.Prime) (hy : y.Prime) (hxy : x ≠ y) :
    Nat.primeCounting x ≠ Nat.primeCounting y := by
  intro h
  exact hxy ((prime_at_count hx).symm.trans ((congrArg prime h).trans (prime_at_count hy)))

theorem indices_distinct : Nat.primeCounting p ≠ Nat.primeCounting q :=
  count_ne pPrime qPrime (by decide +kernel)

private theorem cycle_refutes {u v : ℕ} (hu : 1 < u) (hv : 1 < v)
    (huv : a u = v) (hvu : a v = u) : ¬ (type_of% @OMA.S_oeis_a346063.main) := by
  have trapped (i : ℕ) : a^[i] u = u ∨ a^[i] u = v := by
    induction i with
    | zero => exact Or.inl rfl
    | succ i ih =>
      rw [iterate_succ_apply']
      rcases ih with h | h
      · exact Or.inr (by rw [h, huv])
      · exact Or.inl (by rw [h, hvu])
  intro total
  obtain ⟨i, hi⟩ := total u (by omega)
  rcases trapped i with h | h <;> omega

theorem refutation : ¬ (type_of% @OMA.S_oeis_a346063.main) :=
  cycle_refutes (count_gt_one pPrime p_large) (count_gt_one qPrime q_large) p_step q_step

#print axioms refutation

end A346063Counterexample
