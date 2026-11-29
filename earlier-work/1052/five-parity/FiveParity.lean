import OMAReductions.R_Erdos1052_erdos_1052_R1

/-! Parity of the 5-adic contributions to the unitary-divisor product. -/

open Finset

namespace SolFiveParity

private theorem sum_even {S : Finset ℕ} {f : ℕ → ℕ}
    (h : ∀ p ∈ S, Even (f p)) : Even (∑ p ∈ S, f p) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | @insert p S hp ih =>
    rw [Finset.sum_insert hp]
    exact (h p (by simp)).add (ih fun q hq => h q (Finset.mem_insert_of_mem hq))

theorem second_odd_supplier {n q : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (h5 : Even (n.factorization 5)) (hq : q ∈ n.primeFactors)
    (ho : Odd ((1 + q ^ n.factorization q).factorization 5)) :
    ∃ r ∈ n.primeFactors, r ≠ q ∧ Odd ((1 + r ^ n.factorization r).factorization 5) := by
  classical
  let f (r : ℕ) := (1 + r ^ n.factorization r).factorization 5
  have hbal := congrArg (fun x : ℕ => x.factorization 5)
    (OMA.R_Erdos1052_erdos_1052_R1.prod_eq_two_mul hn)
  change (∏ r ∈ n.primeFactors, (1 + r ^ n.factorization r)).factorization 5 =
    (2 * n).factorization 5 at hbal
  rw [Nat.factorization_prod_apply (by intro r _; positivity),
    Nat.factorization_mul (by decide : (2 : ℕ) ≠ 0) hn.2.ne'] at hbal
  change (∑ r ∈ n.primeFactors, f r) = (2 : ℕ).factorization 5 + n.factorization 5 at hbal
  have hz : (2 : ℕ).factorization 5 = 0 := by decide +kernel
  rw [hz, zero_add] at hbal
  rw [← Finset.sum_erase_add _ _ hq] at hbal
  by_contra! h
  have he : Even (∑ r ∈ n.primeFactors.erase q, f r) := sum_even fun r hr => by
    obtain ⟨hrq, hrn⟩ := Finset.mem_erase.mp hr
    exact Nat.not_odd_iff_even.mp (h r hrn hrq)
  have hh := he.add_odd ho
  rw [hbal] at hh
  exact (Nat.not_odd_iff_even.mpr h5) hh

theorem qualifying_suppliers_both_parities :
    (199 : ℕ).Prime ∧ 199 % 150 = 49 ∧ (200 : ℕ).factorization 5 = 2 ∧
    (499 : ℕ).Prime ∧ 499 % 150 = 49 ∧ (500 : ℕ).factorization 5 = 3 := by
  decide +kernel

theorem h1_second_odd_supplier {n q : ℕ} (hn : Erdos1052.IsUnitaryPerfect n)
    (h5pos : 0 < n.factorization 5)
    (heven : ∀ r ∈ n.primeFactors, r % 3 = 2 → n.factorization r % 2 = 0)
    (hEight : padicValNat 2 n % 8 = 0)
    (hOrder : ∀ t : ℕ, 2 ≤ t → 2 ^ t ∣ padicValNat 2 n → ∀ r : ℕ,
      r.Prime → r ∣ 2 ^ padicValNat 2 n + 1 → 2 ^ (t + 2) ∣ r - 1)
    (hq : q ∈ n.primeFactors)
    (ho : Odd ((1 + q ^ n.factorization q).factorization 5)) :
    ∃ r ∈ n.primeFactors, r ≠ q ∧ r ≠ 2 ∧ r ≠ 5 ∧
      Odd ((1 + r ^ n.factorization r).factorization 5) := by
  have h5mem : 5 ∈ n.primeFactors := by
    rwa [← Nat.support_factorization, Finsupp.mem_support_iff, ← Nat.pos_iff_ne_zero]
  have h5even := Nat.even_iff.mpr (heven 5 h5mem (by decide))
  obtain ⟨r, hr, hrq, hodd⟩ := second_odd_supplier hn h5even hq ho
  have hd : 5 ∣ 1 + r ^ n.factorization r := by
    by_contra h
    rw [Nat.factorization_eq_zero_of_not_dvd h] at hodd
    exact (by decide : ¬ Odd (0 : ℕ)) hodd
  refine ⟨r, hr, hrq, ?_, ?_, hodd⟩
  · rintro rfl
    rw [Nat.factorization_def n Nat.prime_two, Nat.add_comm] at hd
    have hbad := hOrder 3 (by decide) (Nat.dvd_of_mod_eq_zero hEight) 5 (by decide) hd
    exact (by decide : ¬ (2 : ℕ) ^ (3 + 2) ∣ 5 - 1) hbad
  · rintro rfl
    obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h5pos.ne'
    rw [hk, pow_succ] at hd
    have hm : 5 ∣ 5 ^ k * 5 := dvd_mul_left 5 (5 ^ k)
    omega

end SolFiveParity

#print axioms SolFiveParity.h1_second_odd_supplier
#print axioms SolFiveParity.second_odd_supplier
#print axioms SolFiveParity.qualifying_suppliers_both_parities
