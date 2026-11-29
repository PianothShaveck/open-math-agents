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

namespace Seed604

/-- Same open-list representation as S19E1052Fr.opens in the retained checker. -/
def opens (X : List ℕ) : List ℕ :=
  X.filter (fun c => X.all (fun x => (x + 1) % c != 0))

/-- Executable version of the Python `any` test on open endpoints. -/
def seedF (O : List ℕ) : Bool :=
  O.any (fun q => q % 3 == 2 && q % (2^34) == 1)

def seedDeadF (spent : ℕ) (O : List ℕ) : Bool :=
  (spent == 5) && !seedF O

theorem seedF_iff (O : List ℕ) :
    seedF O = true ↔ ∃ q ∈ O, q % 3 = 2 ∧ q % (2^34) = 1 := by
  simp [seedF]

theorem mem_opens_of_source {Q : Finset ℕ} {X : List ℕ} {q : ℕ}
    (hX : ∀ p ∈ X, p ∈ Q) (hq : q ∈ X)
    (root : ∀ p ∈ Q, ¬ q ∣ p+1) : q ∈ opens X := by
  simp only [opens, List.mem_filter, List.all_eq_true, bne_iff_ne, ne_eq]
  exact ⟨hq, fun p hp => fun hz => root p (hX p hp) (Nat.dvd_of_mod_eq_zero hz)⟩

/-- The exact saturated-prefix kill used by the Python probe, now kernel checked.
`spent = 5` must carry the invariant `243 ∣ product(X+1)`; a counter alone is
not a certificate. `O` may be a conservative superset of the open endpoints. -/
theorem seedDeadF_sound {t : ℕ} {Q : Finset ℕ} {X O : List ℕ}
    {spent : ℕ} (ht : 33 ≤ t)
    (hQ : ∀ p ∈ Q, p.Prime ∧ p ≠ 2 ∧ p ≠ 3)
    (E : (2^(2^t)+1)*256*(∏ p ∈ Q, (p+1)) =
      2^(2^t+1)*243*(∏ p ∈ Q, p))
    (hX : ∀ p ∈ X, p ∈ Q)
    (hO : ∀ p ∈ opens X, p ∈ O)
    (ledger : spent = 5 → 243 ∣ ∏ p ∈ X.toFinset, (p+1)) :
    seedDeadF spent O = false := by
  by_cases hs : spent = 5
  · have sub : X.toFinset ⊆ Q := by
      intro p hp
      exact hX p (List.mem_toFinset.mp hp)
    obtain ⟨q,hq,h3,h34,root⟩ := saturated_subset_seed ht hQ E sub (ledger hs)
    have hx : q ∈ X := by simpa using hq
    have yes : seedF O = true := (seedF_iff O).mpr
      ⟨q, hO q (mem_opens_of_source hX hx root), h3, h34⟩
    simp [seedDeadF, yes]
  · simp [seedDeadF, hs]

/-- A completed search subtree may end at this kill. -/
theorem seedDeadF_reject {t : ℕ} {Q : Finset ℕ} {X O : List ℕ}
    {spent : ℕ} (ht : 33 ≤ t)
    (hQ : ∀ p ∈ Q, p.Prime ∧ p ≠ 2 ∧ p ≠ 3)
    (E : (2^(2^t)+1)*256*(∏ p ∈ Q, (p+1)) =
      2^(2^t+1)*243*(∏ p ∈ Q, p))
    (hX : ∀ p ∈ X, p ∈ Q) (hO : ∀ p ∈ opens X, p ∈ O)
    (ledger : spent = 5 → 243 ∣ ∏ p ∈ X.toFinset, (p+1))
    (kill : seedDeadF spent O = true) : False := by
  rw [seedDeadF_sound ht hQ E hX hO ledger] at kill
  contradiction

/-- Direct interface to the zero remaining-budget invariant in the retained
checker's `St`; unlike `spent`, this does not need a second product invariant. -/
theorem seedF_of_zero_budget {t : ℕ} {Q : Finset ℕ} {X O : List ℕ}
    (ht : 33 ≤ t) (hQ : ∀ p ∈ Q, p.Prime ∧ p ≠ 2 ∧ p ≠ 3)
    (E : (2^(2^t)+1)*256*(∏ p ∈ Q, (p+1)) =
      2^(2^t+1)*243*(∏ p ∈ Q, p))
    (hX : ∀ p ∈ X, p ∈ Q) (hO : ∀ p ∈ opens X, p ∈ O)
    (hb : ∑ p ∈ Q.filter (fun p => p ∉ X), (p+1).factorization 3 ≤ 0) :
    seedF O = true := by
  classical
  obtain ⟨q,hq,_,h3,h34,_,root⟩ := distinguished_seed ht hQ E
  have hx : q ∈ X := by
    by_contra hn
    have hm : q ∈ Q.filter (fun p => p ∉ X) := Finset.mem_filter.mpr ⟨hq,hn⟩
    have le := Finset.single_le_sum (f := fun p => (p+1).factorization 3)
      (fun p _ => Nat.zero_le _) hm
    have hd : 3 ∣ q+1 := (show ∀ n : ℕ, n % 3 = 2 → 3 ∣ n+1 from by omega) q h3
    have pos := (by decide : Nat.Prime 3).factorization_pos_of_dvd
      (Nat.succ_ne_zero q) hd
    exact (Nat.not_lt_of_ge (le.trans hb)) pos
  exact (seedF_iff O).mpr ⟨q,hO q (mem_opens_of_source hX hx root),h3,h34⟩

end Seed604
#print axioms Seed604.seedDeadF_sound
#print axioms Seed604.seedDeadF_reject
#print axioms Seed604.seedF_of_zero_budget
