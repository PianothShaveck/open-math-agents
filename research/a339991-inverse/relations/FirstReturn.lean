import CycleData
import OMAStatements.S_oeis_a346136

namespace A346136Counterexample
open OMA.S_oeis_a346136 (step)
open A339991.Cycle (p q pPrime qPrime pSkip qSkip pEdge qEdge)
open Function

private theorem chain {x y e : ℕ} (hx : x.Prime) (hy : 2 < y)
    (edge : (x^2-1)/2^e = y)
    (skip : ∀ i < e, ¬ (((x^2-1)/2^i).Prime ∧ Odd ((x^2-1)/2^i))) :
    (∀ i ≤ e, step^[i+1] x = (x^2-1)/2^i) ∧
      ∀ i < e, ¬(step^[i+1] x).Prime := by
  have low (i : ℕ) (hi : i ≤ e) : y ≤ (x^2-1)/2^i := by
    rw [← edge]
    exact Nat.div_le_div_left (Nat.pow_le_pow_right (by decide) hi) (by positivity)
  have composite (i : ℕ) (hi : i < e) : ¬((x^2-1)/2^i).Prime := by
    intro hp
    exact skip i hi ⟨hp, hp.odd_of_ne_two (ne_of_gt (hy.trans_le (low i hi.le)))⟩
  have terms (i : ℕ) (hi : i ≤ e) : step^[i+1] x = (x^2-1)/2^i := by
    induction i with
    | zero =>
      change step x = _
      rw [step, if_pos hx, pow_two, pow_zero, Nat.div_one]
    | succ i ih =>
      rw [iterate_succ_apply', ih (by omega), step, if_neg (composite i (by omega)),
        Nat.div_div_eq_div_mul, pow_succ 2 i]
  exact ⟨terms, fun i hi => terms i hi.le ▸ composite i hi⟩

/-- First positive return time of the prime in the catalogue's elementary step map. -/
theorem first_return : step^[6903] p = p ∧ ∀ j, 0 < j → j < 6903 → step^[j] p ≠ p := by
  obtain ⟨a,an⟩ := chain pPrime (by decide +kernel : 2 < q) pEdge pSkip
  obtain ⟨b,bn⟩ := chain qPrime (by decide +kernel : 2 < p) qEdge qSkip
  have pq : step^[2087] p = q := (a 2086 (by decide)).trans pEdge
  have qp : step^[4816] q = p := (b 4815 (by decide)).trans qEdge
  constructor
  · rw [show 6903 = 4816+2087 by decide, iterate_add_apply, pq, qp]
  intro j hj hj' same
  rcases lt_trichotomy j 2087 with h | h | h
  · obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hj.ne'
    exact an i (by omega) ((congrArg Nat.Prime same).mpr pPrime)
  · subst j
    exact (by decide +kernel : q ≠ p) (pq.symm.trans same)
  · let i := j-2088
    have he : j = (i+1)+2087 := by dsimp [i]; omega
    rw [he, iterate_add_apply, pq] at same
    exact bn i (by omega) ((congrArg Nat.Prime same).mpr pPrime)

end A346136Counterexample
#print axioms A346136Counterexample.first_return
