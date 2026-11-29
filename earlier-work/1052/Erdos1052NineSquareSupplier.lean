import OMAReductions.R_Erdos1052_erdos_1052_R1

/-! Odd-exponent suppliers for forced square components of a unitary perfect number. -/

namespace NineSimple

private theorem no_square_shift (r x : ℕ) (hr : r = 71 ∨ r = 79) :
    ¬ r ∣ 1 + x ^ 2 := by
  have finite71 : ∀ t : Fin 71, (1 + t.val ^ 2) % 71 ≠ 0 := by decide
  have finite79 : ∀ t : Fin 79, (1 + t.val ^ 2) % 79 ≠ 0 := by decide
  intro divides
  have zero := Nat.mod_eq_zero_of_dvd divides
  have red : (1 + (x % r) ^ 2) % r = (1 + x ^ 2) % r := by
    simp [Nat.add_mod, Nat.pow_mod]
  rcases hr with rfl | rfl
  · exact finite71 ⟨x % 71, Nat.mod_lt _ (by decide)⟩ (red.trans zero)
  · exact finite79 ⟨x % 79, Nat.mod_lt _ (by decide)⟩ (red.trans zero)

theorem odd_supplier {n r : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hr : r = 71 ∨ r = 79) (divides : r ∣ n) :
    ∃ q ∈ n.primeFactors, Odd (n.factorization q) ∧ r ∣ 1 + q ^ n.factorization q := by
  have hp : Nat.Prime r := by rcases hr with rfl | rfl <;> decide
  have total := OMA.R_Erdos1052_erdos_1052_R1.prod_eq_two_mul h
  have d := divides.trans (dvd_mul_left n 2)
  rw [← total] at d
  obtain ⟨q, hq, shift⟩ := (hp.prime.dvd_finsetProd_iff _).mp d
  refine ⟨q,hq,?_,shift⟩
  rcases Nat.even_or_odd (n.factorization q) with ⟨k,hk⟩ | odd
  · exfalso
    apply no_square_shift r (q ^ k) hr
    simpa [hk,pow_add,pow_two] using shift
  · exact odd

theorem repeated_supplier {n r : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hr : r = 71 ∨ r = 79) (divides : r ∣ n)
    (support : ∀ p : ℕ, (p.Prime ∧ 5 ≤ p ∧ n.factorization p = 1) ↔
      p ∈ ({5,7,11,13,17,19,23,31,37} : Finset ℕ)) :
    ∃ q ∈ n.primeFactors, 3 ≤ n.factorization q ∧ Odd (n.factorization q) ∧
      r ∣ 1 + q ^ n.factorization q := by
  obtain ⟨q,mem,odd,shift⟩ := odd_supplier h hr divides
  refine ⟨q,mem,?_,odd,shift⟩
  obtain ⟨j,hj⟩ := odd
  by_contra! small
  have one : n.factorization q = 1 := by omega
  have qp := Nat.prime_of_mem_primeFactors mem
  rw [one,pow_one] at shift
  have le := Nat.le_of_dvd (by omega : 0 < 1+q) shift
  have large : 5 ≤ q := by rcases hr with rfl | rfl <;> omega
  have listed := (support q).mp ⟨qp,large,one⟩
  have bound : q ≤ 37 := by simp at listed; omega
  rcases hr with rfl | rfl <;> omega

end NineSimple

#print axioms NineSimple.repeated_supplier
