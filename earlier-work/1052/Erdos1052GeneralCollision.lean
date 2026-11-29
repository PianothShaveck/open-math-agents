import Mathlib

namespace CoreCollision

/-- Every collection of forced shifts obeys the simple-prime budget. -/
theorem no_square_on_forced {a q e r : ℕ} {T S : Finset ℕ}
    (hq : q.Prime) (hr : r.Prime) (hr2 : r ≠ 2) (hrq : r ≠ q)
    (hp : ∀ p ∈ S, Nat.Prime p) (hT : T ⊆ S)
    (bal : (1+2^a)*(1+q^e)*(∏ p ∈ S, (1+p)) =
      2^(a+1)*q^e*(∏ p ∈ S, p)) :
    ¬ r^2 ∣ (1+q^e)*(∏ p ∈ T, (1+p)) := by
  intro hit
  have sub := Finset.prod_dvd_prod_of_subset _ _ (fun p : ℕ => 1+p) hT
  have full := (hit.trans (Nat.mul_dvd_mul_left (1+q^e) sub)).trans
    (dvd_mul_left _ (1+2^a))
  rw [← mul_assoc, bal] at full
  have cop : Nat.Coprime (r^2) (2^(a+1)*q^e) := by
    exact (((Nat.coprime_primes hr Nat.prime_two).mpr hr2).pow_left 2 |>.pow_right _).mul_right
      ((((Nat.coprime_primes hr hq).mpr hrq).pow_left 2).pow_right _)
  have sq : Squarefree (∏ p ∈ S, p) := by
    refine Finset.squarefree_prod_of_pairwise_isCoprime (fun p hp' t ht ne => ?_)
      (fun p hp' => (hp p hp').squarefree)
    exact Nat.coprime_iff_isRelPrime.mp ((Nat.coprime_primes (hp p hp') (hp t ht)).mpr ne)
  exact hr.not_isUnit (sq r (by simpa [pow_two] using cop.dvd_of_dvd_mul_left full))

end CoreCollision
#print axioms CoreCollision.no_square_on_forced
