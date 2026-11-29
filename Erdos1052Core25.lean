import FiveBound
import Erdos1052Core25Finite

/-! FiveBound.lean is the unchanged upstream proof at main 84006aa6 (blob 412592d2).
Credit to @gregplumbly, @aroth01, @ChristFollower873461 (#39683), and @kumagi (#69668).
The two-adic restrictions and setup are from @adammcarter (#3768).
Here the hypotheses of the bound are discharged and the finite balances excluded. -/
namespace Core25
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1

theorem no_unitary_perfect {n : ℕ} (h : Erdos1052.IsUnitaryPerfect n)
    (hS : ∀ p, p.Prime ∧ p ≠ 2 ∧ p^2 ∣ n ↔ p = 5)
    (he : n.factorization 5 = 2) : False := by
  have bound : padicValNat 2 n ≤ 63 := by
    by_contra! big
    obtain ⟨c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17, c18, c19,
      c20, c21, c22, c23⟩ := H2_two_adic_classes h (z := 5) (by decide) (by decide) (by decide) hS
    have c24 := H2_two_adic_r14 h (z := 5) (by decide) (by decide) (by decide) hS
    obtain ⟨d0, d1, d2, d3, d4, d5, d6, d7, d8, d9⟩ := H2_two_adic_high h (z := 5) (by decide) (by decide) (by decide) hS
    have e6 := c6 (by norm_num)
    have e7 := c7 (by norm_num) (by norm_num) (by norm_num)
    have e15 := c15 (by norm_num)
    have R : ∀ r ∈ ({2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32} : Finset ℕ),
        padicValNat 2 n % 2 ^ (r + 1) ≠ 2 ^ r := by
      intro r hr
      simp only [Finset.mem_insert, Finset.mem_singleton] at hr
      rcases hr with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
        rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        norm_num <;> omega
    have h43 : 43 ≤ padicValNat 2 n := by omega
    by_cases hodd : padicValNat 2 n % 2 = 1
    · obtain ⟨hP, h5, E⟩ := OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1.setup h hS
      rw [he] at E
      have h3 : ¬ 3 ∣ padicValNat 2 n := fun hd => by
        have := five_two_odd_prime_factor h hS he hodd Nat.prime_three hd
        omega
      exact o25_final hP h5 E hodd h43 h3
    by_cases h4 : padicValNat 2 n % 4 = 0
    · obtain ⟨hP, h5, E⟩ := OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1.setup h hS
      rw [he] at E
      have hd := OMA.FiveSquareFourDivides.divisibility h4 R
      obtain ⟨h3, hbig, h13, h7⟩ := OMA.FiveSquareFourDivides.core25_data hP E hd (by omega)
      obtain ⟨h19, h79⟩ := OMA.FiveSquareFourDivides.force_pair five_divisible_leaf_bound hP h5 E hd h43
      have bound := OMA.FiveSquareSpentLedger.saturated_five_ledger_bound _ _ hP h5 hd h3 h7 h13 h19 h79 hbig E
      omega
    · have h2 : padicValNat 2 n % 4 = 2 := by omega
      have := OMA.P_Erdos1052_z5_e2.step_proof h hS he h2
      omega
  obtain ⟨hp, h5, E⟩ := setup h hS
  rw [he] at E
  apply finite_exclusion bound (fun p hm => ⟨(hp p hm).1, (hp p hm).2, fun eq => h5 (eq ▸ hm)⟩)
  simpa only [Nat.add_comm 1, Nat.reducePow, Nat.reduceAdd] using E

open Finset

theorem exclusion {a : ℕ} {S : Finset ℕ}
    (ps : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 5)
    (bal : (1+2^a)*26*(∏ p ∈ S, (1+p)) = 2^(a+1)*25*(∏ p ∈ S,p)) : False := by
  by_cases small : a ≤ 63
  · exact finite_exclusion small ps bal
  have z : 5 ∉ S := fun h => (ps _ h).2.2 rfl
  have t : 2 ∉ S := fun h => (ps _ h).2.1 rfl
  let U := insert 2 (insert 5 S)
  let k (p : ℕ) := if p = 2 then a else if p = 5 then 2 else 1
  let n := ∏ p ∈ U, p^(k p)
  have primes (p) (hp : p ∈ U) : Nat.Prime p := by
    rcases Finset.mem_insert.mp hp with rfl | h
    · decide
    rcases Finset.mem_insert.mp h with rfl | h
    · decide
    exact (ps p h).1
  have nz : n ≠ 0 := Finset.prod_ne_zero_iff.mpr fun p hp => pow_ne_zero _ (primes p hp).ne_zero
  have fact (r : ℕ) : n.factorization r = if r ∈ U then k r else 0 := by
    unfold n
    rw [Nat.factorization_prod_apply (fun p hp => pow_ne_zero _ (primes p hp).ne_zero)]
    calc
      _ = ∑ p ∈ U, (if p = r then k p else 0) := by
        apply Finset.sum_congr rfl
        intro p hp
        rw [(primes p hp).factorization_pow, Finsupp.single_apply]
      _ = _ := by simp
  have factors : n.primeFactors = U := by
    ext p
    rw [← Nat.support_factorization, Finsupp.mem_support_iff]
    rw [fact]
    have hk : k p ≠ 0 := by unfold k; split_ifs <;> omega
    by_cases h : p ∈ U <;> simp [h,hk]
  have separate : (2 : ℕ) ∉ insert 5 S := by simp [t]
  have eqn : (∏ p ∈ n.primeFactors, (1+p^n.factorization p)) = 2*n := by
    rw [factors]
    have factorprod : (∏ p ∈ U, (1+p^n.factorization p)) = ∏ p ∈ U, (1+p^(k p)) :=
      Finset.prod_congr rfl (fun p hp => by rw [fact,if_pos hp])
    rw [factorprod]
    have simple (p) (hp : p ∈ S) : k p = 1 := by simp [k,(ps p hp).2]
    have a1 : (∏ p ∈ S, (1+p^k p)) = ∏ p ∈ S, (1+p) :=
      Finset.prod_congr rfl (fun p hp => by simp [simple p hp])
    have a2 : (∏ p ∈ S, p^k p) = ∏ p ∈ S, p :=
      Finset.prod_congr rfl (fun p hp => by simp [simple p hp])
    simp only [n,U,Finset.prod_insert separate,Finset.prod_insert z,a1,a2]
    simp only [k,if_true,show (5:ℕ) ≠ 2 by decide,if_false]
    rw [pow_succ] at bal
    nlinarith only [bal]
  have f5 : n.factorization 5 = 2 := by simp [fact,U,k]
  have perf : Erdos1052.IsUnitaryPerfect n := by
    refine ⟨?_, Nat.pos_of_ne_zero nz⟩
    have hsum := OMA.R_Erdos1052_erdos_1052_R1.sum_udiv_eq_prod nz
    rw [OMA.R_Erdos1052_erdos_1052_R1.sum_udiv_eq_sum_proper_add nz, eqn] at hsum
    omega
  apply no_unitary_perfect perf _ f5
  · intro p
    constructor
    · rintro ⟨hp,h2,hd⟩
      have h := (hp.pow_dvd_iff_le_factorization nz).mp hd
      rw [fact] at h
      by_contra h5
      simp [k,h2,h5] at h
      split_ifs at h <;> omega
    · rintro rfl
      exact ⟨by decide, by decide, (Nat.Prime.pow_dvd_iff_le_factorization (by decide : Nat.Prime 5) nz).mpr f5.ge⟩
/-- The exponent set in H3, specialized to the core 5². -/
theorem h3_exponents_eq_empty :
    {a : ℕ | 5 ≤ a ∧
      (∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ 5 → ¬ r ^ 2 ∣ 1 + 2 ^ a) ∧
      (∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ 5 → ¬ (r ∣ 1 + 2 ^ a ∧ r ∣ 1 + 5 ^ 2)) ∧
      ∃ S : Finset ℕ, 4 ≤ S.card ∧
        S ⊆ Finset.Icc 3 ((1 + 2 ^ a) * (1 + 5 ^ 2)) ∧
        (∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 5) ∧
        (∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ 5 → r ∣ 1 + 2 ^ a → r ∈ S) ∧
        (∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ 5 → r ∣ 1 + 5 ^ 2 → r ∈ S) ∧
        (1 + 2 ^ a) * (1 + 5 ^ 2) * (∏ p ∈ S, (1 + p)) =
          2 ^ (a + 1) * 5 ^ 2 * (∏ p ∈ S, p) ∧
        (S.filter (fun t => ordCompl[2] (1 + t) = 1)).card *
          ((S.filter (fun t => ordCompl[2] (1 + t) = 1)).card + 3) ≤ 2 * (a + 1) ∧
        ∀ p ∈ S, ∀ r : ℕ, r.Prime → 3 ≤ r → r ∣ 1 + p → r = 5 ∨ r ∈ S} = ∅ := by
  apply Set.eq_empty_iff_forall_notMem.mpr
  rintro a ⟨ha, _, _, S, _, _, ps, _, _, bal, _, _⟩
  exact exclusion ps bal

end Core25
#print axioms Core25.exclusion

#print axioms Core25.h3_exponents_eq_empty

#print axioms Core25.no_unitary_perfect
