import Mathlib

/-! A large prime factor of a term in the window can force the carry count to vanish. -/

theorem carry_count_eq_zero_of_large_prime
    {n i p : ℕ} (hi : i < n) (hsmall : 2 * i < p)
    (hlarge : 2 * n < p ^ 2) (hdvd : p ∣ n - i) :
    ((Finset.Icc 1 (Nat.log p (2 * n))).filter
      (fun j => p ^ j ≤ 2 * (n % p ^ j))).card = 0 := by
  apply Finset.card_eq_zero.mpr
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro j hj
  obtain ⟨hj, hcarry⟩ := Finset.mem_filter.mp hj
  obtain ⟨hj₁, hj₂⟩ := Finset.mem_Icc.mp hj
  have hn : 2 * n ≠ 0 := by omega
  have hlog := Nat.log_lt_of_lt_pow hn hlarge
  have heq : j = 1 := by omega
  subst j
  have hmod : n % p = i := by
    have he : n = (n - i) + i := by omega
    have hip : i < p := by omega
    calc
      n % p = ((n - i) + i) % p := congrArg (· % p) he
      _ = ((n - i) % p + i % p) % p := Nat.add_mod ..
      _ = i := by
        simp [Nat.mod_eq_zero_of_dvd hdvd, Nat.mod_eq_of_lt hip]
  rw [pow_one, hmod] at hcarry
  omega

theorem carry_bound_fails_of_large_prime
    {n i p : ℕ} (hp : p.Prime) (hi : i < n) (hsmall : 2 * i < p)
    (hlarge : 2 * n < p ^ 2) (hdvd : p ∣ n - i) :
    ((Finset.Icc 1 (Nat.log p (2 * n))).filter
      (fun j => p ^ j ≤ 2 * (n % p ^ j))).card < (n - i).factorization p := by
  rw [carry_count_eq_zero_of_large_prime hi hsmall hlarge hdvd]
  exact hp.factorization_pos_of_dvd (by omega) hdvd

#print axioms carry_bound_fails_of_large_prime

/-- Every residue class has arbitrarily large failures at each prescribed offset.
The offending prime has cofactor at most the modulus. -/
theorem progression_carry_failure_at_offset
    {M : ℕ} (hM : 0 < M) (r i N B : ℕ) :
    ∃ n p q : ℕ, N < n ∧ i < n ∧ n ≡ r [MOD M] ∧ p.Prime ∧ B < p ∧
      0 < q ∧ q ≤ M ∧ n = p * q + i ∧
      ((Finset.Icc 1 (Nat.log p (2 * n))).filter
        (fun j => p ^ j ≤ 2 * (n % p ^ j))).card < (n - i).factorization p := by
  obtain ⟨p, hpbig, hp⟩ := Nat.exists_infinite_primes (2 * M + 2 * i + N + B + 2)
  have : NeZero M := ⟨by omega⟩
  have hc : p.Coprime M := hp.coprime_iff_not_dvd.mpr fun h =>
    (show ¬ p ≤ M by omega) (Nat.le_of_dvd hM h)
  let u : (ZMod M)ˣ := ZMod.unitOfCoprime p hc
  let x : ZMod M := (↑(u⁻¹) : ZMod M) * ((r : ZMod M) - (i : ZMod M))
  let q := if x.val = 0 then M else x.val
  have hx := x.val_lt
  have hq : 0 < q ∧ q ≤ M := by
    dsimp [q]
    split <;> omega
  have hqcast : (q : ZMod M) = x := by
    dsimp [q]
    split
    · rename_i hz
      rw [← ZMod.natCast_zmod_val x, hz]
      simp
    · exact ZMod.natCast_zmod_val x
  let n := p * q + i
  have hpq : p ≤ p * q := by
    simpa using Nat.mul_le_mul_left p (show 1 ≤ q by omega)
  have hn : N < n ∧ i < n := by dsimp [n]; omega
  refine ⟨n, p, q, hn.1, hn.2, ?_, hp, by omega, hq.1, hq.2, rfl, ?_⟩
  · apply (ZMod.natCast_eq_natCast_iff n r M).mp
    change ((p * q + i : ℕ) : ZMod M) = _
    push_cast
    rw [hqcast, show (p : ZMod M) = (u : ZMod M) from (ZMod.coe_unitOfCoprime p hc).symm]
    simp [x, ← mul_assoc]
  · apply carry_bound_fails_of_large_prime hp hn.2 (by omega)
    · have hmul : p * q ≤ p * M := Nat.mul_le_mul_left p hq.2
      have hstep : p * (2 * M + 2 * i + 1) ≤ p * p :=
        Nat.mul_le_mul_left p (by omega)
      dsimp [n]
      nlinarith
    · change p ∣ p * q + i - i
      rw [Nat.add_sub_cancel_right]
      exact Nat.dvd_mul_right p q

#print axioms progression_carry_failure_at_offset
