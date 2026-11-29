import Mathlib

set_option maxRecDepth 4000
namespace CoreCollision

/-- Under H3's balance, two shifts cannot spend the same simple odd prime. -/
theorem excludes181 {a q e : ℕ} {S : Finset ℕ} (hq : q.Prime)
    (hq7 : q ≠ 7) (hq13 : q ≠ 13) (hq181 : q ≠ 181)
    (ps : ∀ p ∈ S, Nat.Prime p)
    (seed : ∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ q → r ∣ 1 + q ^ e → r ∈ S)
    (closed : ∀ p ∈ S, ∀ r : ℕ, r.Prime → 3 ≤ r → r ∣ 1 + p → r = q ∨ r ∈ S)
    (bal : (1 + 2 ^ a) * (1 + q ^ e) * (∏ p ∈ S, (1 + p)) =
      2 ^ (a + 1) * q ^ e * (∏ p ∈ S, p)) : ¬ 181 ∣ 1 + q ^ e := by
  intro h
  have h181 := seed 181 (by decide) (by decide) (Ne.symm hq181) h
  have h13 := (closed 181 h181 13 (by decide) (by decide) (by decide)).resolve_left (Ne.symm hq13)
  have sub : ({13,181} : Finset ℕ) ⊆ S := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl <;> assumption
  have hd := Finset.prod_dvd_prod_of_subset _ _ (fun p : ℕ => 1+p) sub
  have pair : (49 : ℕ) ∣ ∏ p ∈ ({13,181} : Finset ℕ), (1+p) := by decide
  have full := (pair.trans hd).trans (dvd_mul_left _ ((1+2^a)*(1+q^e)))
  rw [bal] at full
  have c : Nat.Coprime 49 (2^(a+1)*q^e) := by
    have c7 : Nat.Coprime 7 q := (Nat.coprime_primes (by decide) hq).mpr (Ne.symm hq7)
    exact ((show Nat.Coprime 49 2 by decide).pow_right _).mul_right ((c7.pow_left 2).pow_right e)
  have sq : Squarefree (∏ p ∈ S, p) := by
    refine Finset.squarefree_prod_of_pairwise_isCoprime (fun p hp r hr ne => ?_)
      (fun p hp => (ps p hp).squarefree)
    exact Nat.coprime_iff_isRelPrime.mp ((Nat.coprime_primes (ps p hp) (ps r hr)).mpr ne)
  exact (by decide : ¬ IsUnit (7 : ℕ)) (sq 7 (c.dvd_of_dvd_mul_left full))

/-- Every odd multiple of the exponent two preserves the obstruction
for either square root of -1 modulo 181. -/
theorem core_family {q k : ℕ} (hk : Odd k)
    (hq : q ≡ 19 [MOD 181] ∨ q ≡ 162 [MOD 181]) : 181 ∣ 1 + q^(2*k) := by
  have base : 181 ∣ q^2 + 1 := by
    rcases hq with h | h
    all_goals
      have eqn := ((h.pow 2).add_right 1)
      exact Nat.modEq_zero_iff_dvd.mp (eqn.trans (by decide))
  have h := hk.nat_add_dvd_pow_add_pow (q^2) 1
  simpa [pow_mul, add_comm] using base.trans h

/-- Any fixed collection of odd prime-square tests has a common
period along which the binary seed matches 129. -/
theorem binary_repeats {m : ℕ} (hm : Nat.Coprime 2 m) (t : ℕ) :
    1 + 2^(7 + m.totient*t) ≡ 129 [MOD m] := by
  have h := ((Nat.ModEq.pow_totient hm).pow t).mul_left (2^7)
  simpa [pow_add, pow_mul] using h.add_left 1

/-- Exact remaining balance when the 11² core and the observed binary
roots 3 and 43 force the four displayed primes. U and V are the
products of the remaining shifts and primes respectively. -/
theorem residual11 {a U V : ℕ}
    (h : (1+2^a)*122*(4*44*62*32)*U =
      2^(a+1)*121*(3*43*61*31)*V) :
    1024*(1+2^a)*U = 1419*2^a*V := by
  rw [pow_succ] at h
  nlinarith only [h]

end CoreCollision
#print axioms CoreCollision.excludes181

#print axioms CoreCollision.core_family
#print axioms CoreCollision.binary_repeats

#print axioms CoreCollision.residual11

