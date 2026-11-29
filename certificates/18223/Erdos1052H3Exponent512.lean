import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H4_R2_H1_R1_H2_R1_H1_R1

/-! Exponent restriction for the original H3 of @sarrazola (#78946).
The concrete Lucas certificates follow the pattern used by @adammcarter.
The prime factor of 17^256+1 was found with GMP-ECM and independently checked with PARI. -/
namespace OMA.H3Exponent17

open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (kernel_balance_one facts prime_dvd_prime_pow)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1 (simple_of_unique_repeated)

private theorem prime_6115414751 : Nat.Prime 6115414751 := by
  refine lucas_primality 6115414751 (19 : ZMod 6115414751) ?_ (fun q hq hd => ?_)
  · rw [show 6115414751 - 1 = 6115414750 from by norm_num]
    reduce_mod_char
  · rw [show 6115414751 - 1 = [2^1, 5^3, 167^1, 146477^1].prod from by norm_num] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · have eq := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst q
      rw [show (6115414751 - 1) / 2 = 3057707375 from by norm_num]
      have h : (19 : ZMod 6115414751) ^ 3057707375 = 6115414750 := by reduce_mod_char
      rw [h]
      decide
    · have eq := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst q
      rw [show (6115414751 - 1) / 5 = 1223082950 from by norm_num]
      have h : (19 : ZMod 6115414751) ^ 1223082950 = 2820634584 := by reduce_mod_char
      rw [h]
      decide
    · have eq := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst q
      rw [show (6115414751 - 1) / 167 = 36619250 from by norm_num]
      have h : (19 : ZMod 6115414751) ^ 36619250 = 2596370914 := by reduce_mod_char
      rw [h]
      decide
    · have eq := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst q
      rw [show (6115414751 - 1) / 146477 = 41750 from by norm_num]
      have h : (19 : ZMod 6115414751) ^ 41750 = 4389909166 := by reduce_mod_char
      rw [h]
      decide

private theorem prime_150292432920577 : Nat.Prime 150292432920577 := by
  refine lucas_primality 150292432920577 (5 : ZMod 150292432920577) ?_ (fun q hq hd => ?_)
  · rw [show 150292432920577 - 1 = 150292432920576 from by norm_num]
    reduce_mod_char
  · rw [show 150292432920577 - 1 = [2^13, 3^1, 6115414751^1].prod from by norm_num] at hd
    obtain ⟨x,hx,hqx⟩ := (Prime.dvd_prod_iff hq.prime).mp hd
    simp only [List.mem_cons,List.mem_nil_iff,or_false] at hx
    rcases hx with rfl | rfl | rfl
    · have eq := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst q
      rw [show (150292432920577 - 1) / 2 = 75146216460288 from by norm_num]
      have h : (5 : ZMod 150292432920577) ^ 75146216460288 = 150292432920576 := by reduce_mod_char
      rw [h]
      decide
    · have eq := (Nat.prime_dvd_prime_iff_eq hq (by norm_num)).mp (hq.dvd_of_dvd_pow hqx)
      subst q
      rw [show (150292432920577 - 1) / 3 = 50097477640192 from by norm_num]
      have h : (5 : ZMod 150292432920577) ^ 50097477640192 = 56016727628818 := by reduce_mod_char
      rw [h]
      decide
    · have eq := (Nat.prime_dvd_prime_iff_eq hq prime_6115414751).mp (hq.dvd_of_dvd_pow hqx)
      subst q
      rw [show (150292432920577 - 1) / 6115414751 = 24576 from by norm_num]
      have h : (5 : ZMod 150292432920577) ^ 24576 = 72388654544938 := by reduce_mod_char
      rw [h]
      decide

theorem exponent_dvd_512 {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (uniq : ∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=17)
    (ex : 256 ∣ n.factorization 17)
    (no13 : ∀ p : ℕ, p.Prime → p≠2 → p≠17 → p∣n → ¬13∣p+1) :
    512 ∣ n.factorization 17 := by
  classical
  obtain ⟨hzn,hs⟩ := simple_of_unique_repeated h.2.ne' uniq
  have hz : Nat.Prime 17 := by decide
  obtain ⟨primes,E⟩ := kernel_balance_one h (Nat.mem_primeFactors.mpr ⟨hz,hzn,h.2.ne'⟩) (by decide) hs
  obtain ⟨_,_,_,_,_,_,seed,_⟩ := facts primes (prime_dvd_prime_pow (e := n.factorization 17) hz) E
  obtain ⟨t,ht⟩ := ex
  rcases Nat.even_or_odd t with ⟨k,hk⟩ | odd
  · exact ⟨k,by omega⟩
  have initial : 150292432920577 ∣ (17:ℕ)^256+1 := by decide
  have hit : 150292432920577 ∣ 1+17^(n.factorization 17) := by
    simpa [ht,pow_mul,add_comm] using initial.trans (odd.nat_add_dvd_pow_add_pow (17^256) 1)
  have hp := seed _ prime_150292432920577 (by decide) (by simp) hit
  have hd := Nat.dvd_of_mem_primeFactors (Finset.mem_of_mem_erase (Finset.mem_filter.mp hp).1)
  exact False.elim (no13 _ prime_150292432920577 (by decide) (by decide) hd (by decide))

/-- The amount already consumed by any subset of simple primes is a lower bound
on the exponent of 17 in every completion. -/
theorem shift_budget {P X : Finset ℕ} {m e : ℕ}
    (primes : ∀ p ∈ P, p.Prime ∧ p ≠ 17) (sub : X ⊆ P)
    (E : (2^m+1)*(1+17^e)*(∏ p ∈ P,(p+1)) =
         2^(m+1)*17^e*(∏ p ∈ P,p)) :
    (∑ p ∈ X,(p+1).factorization 17) ≤ e := by
  have hpos : (∏ p ∈ P,p) ≠ 0 := Finset.prod_ne_zero_iff.mpr fun p hp => (primes p hp).1.ne_zero
  have d := Finset.prod_dvd_prod_of_subset X P (fun p : ℕ => p+1) sub
  have d' := d.trans (dvd_mul_left (∏ p ∈ P,(p+1)) ((2^m+1)*(1+17^e)))
  rw [E] at d'
  have le := (Nat.factorization_le_iff_dvd (by positivity) (mul_ne_zero (by positivity) hpos)).mpr d' 17
  have sumZ : (∑ p ∈ P,p.factorization 17) = 0 := by
    apply Finset.sum_eq_zero
    intro p hp
    exact Nat.factorization_eq_zero_of_not_dvd fun hd => (primes p hp).2
      ((Nat.prime_dvd_prime_iff_eq (by decide : Nat.Prime 17) (primes p hp).1).mp hd).symm
  have two : ¬17 ∣ 2^(m+1) := fun h => (by decide : ¬17∣2) ((by decide : Nat.Prime 17).dvd_of_dvd_pow h)
  rw [Nat.factorization_mul (by positivity) hpos,Finsupp.add_apply,
      Nat.factorization_mul (by positivity) (by positivity),Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd two,Nat.factorization_pow_self (by decide : Nat.Prime 17),
      Nat.factorization_prod_apply (fun p hp => (primes p hp).1.ne_zero),sumZ,
      Nat.factorization_prod_apply (fun _ _ => Nat.succ_ne_zero _)] at le
  simpa using le

end OMA.H3Exponent17

#print axioms OMA.H3Exponent17.exponent_dvd_512


#print axioms OMA.H3Exponent17.shift_budget
