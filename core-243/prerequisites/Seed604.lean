import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1
import Mathlib.NumberTheory.Fermat

/-! Necessary seed restrictions for the 256/243 balance. -/

open Finset
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1

namespace Seed604

-- Uses the seed and source uniqueness lemmas of adammcarter's reduction.
set_option maxHeartbeats 2000000 in
theorem distinguished_seed {t : ℕ} {Q : Finset ℕ} (ht : 33 ≤ t)
    (hQ : ∀ p ∈ Q, p.Prime ∧ p ≠ 2 ∧ p ≠ 3)
    (E : (2^(2^t)+1)*256*(∏ p ∈ Q, (p+1)) =
      2^(2^t+1)*243*(∏ p ∈ Q, p)) :
    ∃ q ∈ Q, q.Prime ∧ q % 3 = 2 ∧ q % (2^34) = 1 ∧
      2^34+1 ≤ q ∧ (∀ p ∈ Q, ¬ q ∣ p+1) := by
  have hm : (2^(2^t)+1) % 3 = 2 := by
    obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le (show 1 ≤ t by omega)
    rw [hu, pow_add, pow_one, pow_mul]
    norm_num [Nat.add_mod, Nat.pow_mod]
  obtain ⟨q, hq, hqd, hq3⟩ := exists_prime_mod3 _ hm
  have hq2 : q ≠ 2 := by
    intro eq
    subst q
    have h := (Nat.dvd_add_right (dvd_pow_self 2 (by positivity : 2^t ≠ 0))).mp hqd
    norm_num at h
  have hk : ∀ c : ℕ, c.Prime → c ∣ 243 → c ∈ ({3} : Finset ℕ) := by
    simpa using (prime_dvd_prime_pow (z:=3) (e:=5) (by norm_num))
  obtain ⟨_, mem, _, disjoint, _⟩ := facts (fun p hp => ⟨(hQ p hp).1,(hQ p hp).2.1⟩) hk E
  have hn : q ∉ ({3} : Finset ℕ) := by simpa using (show q ≠ 3 by omega)
  have hmem := mem q hq hq2 hn hqd
  obtain ⟨k, hk⟩ := Nat.pow_pow_add_primeFactors_one_lt hq hq2 hqd
  have hkpos : 0 < k := by
    by_contra h
    have : k = 0 := by omega
    simp [this] at hk
    exact hq.ne_one hk
  have hpow : 2^34 ∣ 2^(t+1) := pow_dvd_pow 2 (by omega)
  have hdiv : 2^34 ∣ k*2^(t+1) := hpow.mul_left k
  refine ⟨q,hmem,hq,hq3,?_,?_,fun p hp => disjoint q hq hq2 hn hqd p hp⟩
  · rw [hk, Nat.add_mod, Nat.mod_eq_zero_of_dvd hdiv]
    norm_num
  · have hp := Nat.pow_le_pow_right (by decide : 0 < 2) (show 34 ≤ t+1 by omega)
    have hkone : 1 ≤ k := hkpos
    have hm : 2^(t+1) ≤ k*2^(t+1) := by
      simpa only [one_mul] using Nat.mul_le_mul_right (2^(t+1)) hkone
    rw [hk]
    exact Nat.add_le_add_right (hp.trans hm) 1

set_option maxHeartbeats 2000000 in
theorem saturated_subset_seed {t : ℕ} {Q X : Finset ℕ} (ht : 33 ≤ t)
    (hQ : ∀ p ∈ Q, p.Prime ∧ p ≠ 2 ∧ p ≠ 3)
    (E : (2^(2^t)+1)*256*(∏ p ∈ Q, (p+1)) =
      2^(2^t+1)*243*(∏ p ∈ Q, p)) (hX : X ⊆ Q)
    (full : 243 ∣ ∏ p ∈ X, (p+1)) :
    ∃ q ∈ X, q % 3 = 2 ∧ q % (2^34) = 1 ∧
      (∀ p ∈ Q, ¬ q ∣ p+1) := by
  obtain ⟨q,hq,pr,res,ord,_,root⟩ := distinguished_seed ht hQ E
  have inside : q ∈ X := by
    by_contra hn
    have mod_three : ∀ n : ℕ, n % 3 = 2 → 3 ∣ n+1 := by omega
    have hd3 : 3 ∣ q+1 := mod_three q res
    have hd729 : 729 ∣ ∏ p ∈ Q, (p+1) := by
      have hd := Nat.mul_dvd_mul hd3 full
      have sub : insert q X ⊆ Q := Finset.insert_subset hq hX
      have hp := Finset.prod_dvd_prod_of_subset (insert q X) Q (fun p : ℕ => p+1) sub
      rw [Finset.prod_insert hn] at hp
      exact hd.trans hp
    have hright : 729 ∣ 2^(2^t+1)*243*(∏ p ∈ Q,p) := by
      rw [← E]
      exact hd729.mul_left _
    have hc : 3 ∣ 2^(2^t+1)*(∏ p ∈ Q,p) := by
      have he : 2^(2^t+1)*243*(∏ p ∈ Q,p) = 243*(2^(2^t+1)*(∏ p ∈ Q,p)) := by ring
      rw [he] at hright
      exact (Nat.mul_dvd_mul_iff_left (by decide : 0 < 243)).mp hright
    have cop : Nat.Coprime 3 (2^(2^t+1)*(∏ p ∈ Q,p)) := by
      apply Nat.Coprime.mul_right
      · exact (by decide : Nat.Coprime 3 2).pow_right _
      · apply Nat.coprime_prod_right_iff.mpr
        intro p hp
        exact (Nat.coprime_primes (by decide) (hQ p hp).1).mpr (Ne.symm (hQ p hp).2.2)
    have impossible := cop.eq_one_of_dvd hc
    norm_num at impossible
  exact ⟨q,inside,res,ord,root⟩

end Seed604

#print axioms Seed604.distinguished_seed
#print axioms Seed604.saturated_subset_seed
