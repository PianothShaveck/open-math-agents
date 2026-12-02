import Smooth

namespace CyclotomicSmooth
open Polynomial

/-- Every polynomial dividing a translated torsion equation satisfies the
Wilson bound at arbitrarily large arguments. The maximal prime divisor is
bounded by the square root scale of the untranslated argument. -/
theorem translated_divisor (P : ℤ[X]) (h : ℤ) (k t : ℕ) (hk : 0 < k)
    (hP : P ∣ (((X + C h)^k - 1)^t)) (A : ℕ) :
    ∃ n : ℕ, A < n ∧ P.eval (n:ℤ) ≠ 0 ∧
      ∀ p : ℕ, p.Prime → (p:ℤ) ∣ P.eval (n:ℤ) → p ≤ n := by
  obtain ⟨m,hm,H⟩ := binomial_smooth (2*k) (by omega)
  let b := A + h.natAbs + 2
  let u := b^m
  have hb : 2 ≤ b := by dsimp [b]; omega
  have hbu : b ≤ u := Nat.le_self_pow hm.ne' _
  have h1 : (2:ℤ) ≤ u := by exact_mod_cast hb.trans hbu
  have h2 : h + A < (u:ℤ) := by dsimp [b] at hbu; omega
  let y : ℤ := (u:ℤ)^2-h
  have hy : (u:ℤ) ≤ y := by dsimp [y]; nlinarith
  have hy' : (y.toNat:ℤ) = y := Int.toNat_of_nonneg (by omega)
  have hshift : (y.toNat:ℤ) + h = (u:ℤ)^2 := by rw [hy']; dsimp [y]; ring
  have hdiv : P.eval (y.toNat:ℤ) ∣ ((((u:ℤ)^2)^k-1)^t) := by
    obtain ⟨a,ha⟩ := hP
    exact ⟨a.eval (y.toNat:ℤ), by
      simpa only [eval_pow,eval_sub,eval_one,eval_X,eval_C,eval_add,eval_mul,hshift]
        using congrArg (eval (y.toNat:ℤ)) ha⟩
  have htwo : 1 < ((u:ℤ)^2)^k :=
    one_lt_pow₀ (by nlinarith) hk.ne'
  refine ⟨y.toNat, by dsimp [b] at hbu; omega, ?_, ?_⟩
  · intro hz
    rw [hz,zero_dvd_iff] at hdiv
    exact (pow_ne_zero _ (by omega : ((u:ℤ)^2)^k-1 ≠ 0)) hdiv
  · intro p hp hpdiv
    have hprime := Nat.prime_iff_prime_int.mp hp
    have hd := hprime.dvd_of_dvd_pow (hpdiv.trans hdiv)
    have bound := H b hb p hp (by simpa only [pow_mul,Nat.cast_pow,u] using hd)
    omega

#print axioms translated_divisor
end CyclotomicSmooth
