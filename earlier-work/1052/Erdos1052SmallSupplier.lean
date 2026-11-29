import Mathlib

namespace Erdos1052SmallSupplier

theorem simple_supplier_multiplier {q z k : ℕ}
    (hq2 : q % 2 = 1) (hq3 : q % 3 = 1)
    (hz2 : z % 2 = 1) (hz3 : z % 3 = 2)
    (hs : q + 1 = k * z) :
    k % 6 = 4 := by
  have h2 : (q + 1) % 2 = (k * z) % 2 :=
    congrArg (fun x : ℕ => x % 2) hs
  have h3 : (q + 1) % 3 = (k * z) % 3 :=
    congrArg (fun x : ℕ => x % 3) hs
  rw [Nat.mul_mod, hz2, mul_one] at h2
  rw [Nat.mul_mod, hz3] at h3
  omega

theorem simple_supplier_ge {q z : ℕ}
    (hq2 : q % 2 = 1) (hq3 : q % 3 = 1)
    (hz2 : z % 2 = 1) (hz3 : z % 3 = 2)
    (hs : z ∣ q + 1) :
    4 * z ≤ q + 1 := by
  obtain ⟨k, hk⟩ := hs
  rw [mul_comm z k] at hk
  have hm := simple_supplier_multiplier hq2 hq3 hz2 hz3 hk
  rw [hk]
  exact Nat.mul_le_mul_right z (by omega)

theorem simple_supplier_257_ge {q : ℕ}
    (hp : q.Prime) (hq2 : q % 2 = 1)
    (hq3 : q % 3 = 1) (hq5 : q % 5 ≠ 4)
    (hs : 257 ∣ q + 1) :
    4111 ≤ q := by
  obtain ⟨k, hk⟩ := hs
  rw [mul_comm 257 k] at hk
  have hm := simple_supplier_multiplier hq2 hq3 (z := 257) (by decide) (by decide) hk
  by_contra hn
  have hk' : k = 4 ∨ k = 10 := by omega
  rcases hk' with rfl | rfl
  · have heq : q = 1027 := by omega
    rcases (heq ▸ hp).eq_one_or_self_of_dvd 13 ⟨79, rfl⟩ with h | h <;> omega
  · exact hq5 (by omega)

theorem simple_supplier_257_sharp :
    Nat.Prime 4111 ∧ 4111 % 2 = 1 ∧ 4111 % 3 = 1 ∧
      4111 % 5 ≠ 4 ∧ 257 ∣ 4111 + 1 := by
  norm_num

theorem odd_supplier_ge {q e z : ℕ}
    (hq2 : q % 2 = 1) (hq3 : q % 3 = 1 ∨ q % 3 = 2 ∧ Even e)
    (hz2 : z % 2 = 1) (hz3 : z % 3 = 2)
    (hs : z ∣ q ^ e + 1) :
    4 * z ≤ q ^ e + 1 := by
  have hp2 : q ^ e % 2 = 1 := by
    simp [Nat.pow_mod, hq2]
  have hp3 : q ^ e % 3 = 1 := by
    rcases hq3 with h | ⟨h, k, hk⟩
    · simp [Nat.pow_mod, h]
    · have hsquare : q ^ 2 % 3 = 1 := by
        rw [Nat.pow_mod, h]
      rw [show e = 2 * k by omega, pow_mul, Nat.pow_mod, hsquare, one_pow]
      rfl
  exact simple_supplier_ge hp2 hp3 hz2 hz3 hs

theorem odd_supplier_ge_of_H2_conditions {n q z : ℕ}
    (hn3 : ¬ 3 ∣ n)
    (he : ∀ q ∈ n.primeFactors, q % 3 = 2 → n.factorization q % 2 = 0)
    (hq : q ∈ n.primeFactors) (hqne : q ≠ 2)
    (hz : z.Prime) (hzne : z ≠ 2) (hz3 : z % 3 = 2)
    (hs : z ∣ 1 + q ^ n.factorization q) :
    4 * z ≤ 1 + q ^ n.factorization q := by
  have hp := Nat.prime_of_mem_primeFactors hq
  have hq3 : q % 3 ≠ 0 := by
    intro h
    exact hn3 ((Nat.dvd_of_mod_eq_zero h).trans (Nat.dvd_of_mem_primeFactors hq))
  have hq3' : q % 3 = 1 ∨ q % 3 = 2 ∧ Even (n.factorization q) := by
    by_cases h : q % 3 = 1
    · exact Or.inl h
    · have h2 : q % 3 = 2 := by omega
      exact Or.inr ⟨h2, ⟨n.factorization q / 2, by have := he q hq h2; omega⟩⟩
  simpa only [add_comm 1] using
    odd_supplier_ge (hp.eq_two_or_odd.resolve_left hqne) hq3'
      (hz.eq_two_or_odd.resolve_left hzne) hz3 (by simpa only [add_comm 1] using hs)

theorem H2_odd_supplier_ge {n q z : ℕ}
    (hn3 : ¬ 3 ∣ n)
    (he : ∀ q ∈ n.primeFactors, q % 3 = 2 → n.factorization q % 2 = 0)
    (hq : q ∈ n.primeFactors) (hqne : q ≠ 2)
    (hz : z.Prime) (hz96 : z % 96 = 65)
    (hs : Odd ((1 + q ^ n.factorization q).factorization z)) :
    4 * z ≤ 1 + q ^ n.factorization q := by
  apply odd_supplier_ge_of_H2_conditions hn3 he hq hqne hz (by omega) (by omega)
  exact Nat.dvd_of_factorization_pos (by obtain ⟨k, hk⟩ := hs; omega)

end Erdos1052SmallSupplier
