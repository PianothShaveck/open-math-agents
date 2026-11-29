import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R2_H3_R1_H1_R1_H2_R1
import Erdos1052Core121Finite

/-! Exclusion of the fixed core 11² from H3 of reduction #63037. -/
namespace Core121
open Finset
/- The four checked lemmas in #57031 are private in its legacy Lean module. -/
open Lean Elab Command in
run_cmd do
  let modName := `OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R2_H3_R1_H1_R1_H2_R1
  let ns := `OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R2_H3_R1_H1_R1_H2_R1
  for name in [`cut0, `setting, `five_dvd_two_pow_add_one_iff, `binary_of_five] do
    let decl := mkPrivateNameCore modName (ns ++ name)
    unless (← getEnv).contains decl do throwError "missing {decl}"
    modifyEnv fun env => Lean.addAlias env (`Core121 ++ name) decl

private theorem large {a : ℕ} {S : Finset ℕ} (ha : 64 ≤ a)
    (ps : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 11)
    (bal : (1+2^a)*122*(∏ p ∈ S, (1+p)) = 2^(a+1)*121*(∏ p ∈ S,p)) : False := by
  have hP (p) (h : p ∈ S) := And.intro (ps p h).1 (ps p h).2.1
  have E : (2^a+1)*(1+11^2)*(∏ p ∈ S, (p+1)) = 2^(a+1)*11^2*(∏ p ∈ S,p) := by
    change (2^a+1)*122*(∏ p ∈ S, (p+1)) = _
    convert bal using 1 <;> simp [add_comm]
  have z : 11 ∉ S := fun h => (ps _ h).2.2 rfl
  have t : 2 ∉ S := fun h => (ps _ h).2.1 rfl
  have five : 5 ∈ S := by
    by_contra missing
    apply cut0 (setting hP E ha 2 le_rfl)
    refine ⟨by simp, by decide, ?_, ?_⟩
    · simp [z,missing]
    · intro p hp hlt
      have := (ps p hp).1.two_le
      have := (ps p hp).2.1
      omega
  have mod4 := (five_dvd_two_pow_add_one_iff _).mp (binary_of_five hP E ha five)
  let U := insert 2 (insert 11 S)
  let k (p : ℕ) := if p = 2 then a else if p = 11 then 2 else 1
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
  have separate : (2 : ℕ) ∉ insert 11 S := by simp [t]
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
    simp only [k,if_true,show (11:ℕ) ≠ 2 by decide,if_false]
    rw [pow_succ] at bal
    nlinarith only [bal]
  have f2 : n.factorization 2 = a := by simp [fact,U,k]
  have f11 : n.factorization 11 = 2 := by simp [fact,U,k]
  apply Core11.no_context
  apply Core11.context_of_balanced nz eqn _ _ _ _ f11
  · intro p
    constructor
    · rintro ⟨hp,h2,hd⟩
      have h := (hp.pow_dvd_iff_le_factorization nz).mp hd
      rw [fact] at h
      by_contra h11
      simp [k,h2,h11] at h
      split_ifs at h <;> omega
    · rintro rfl
      exact ⟨by decide, by decide, (Nat.Prime.pow_dvd_iff_le_factorization (by decide : Nat.Prime 11) nz).mpr f11.ge⟩
  · rw [f2,Nat.even_iff]; omega
  · apply Nat.dvd_of_mem_primeFactors
    rw [factors]
    simp [U,five]
  · omega

theorem exclusion {a : ℕ} {S : Finset ℕ} (ha : 5 ≤ a)
    (ps : ∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 11)
    (bal : (1+2^a)*(1+11^2)*(∏ p ∈ S, (1+p)) = 2^(a+1)*11^2*(∏ p ∈ S,p)) : False := by
  by_cases h : a ≤ 63
  · exact finite_exclusion ha h ps bal
  · exact large (by omega) ps bal

/-- The exponent set in H3, specialized to the core 11². -/
theorem h3_exponents_eq_empty :
    {a : ℕ | 5 ≤ a ∧
      (∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ 11 → ¬ r ^ 2 ∣ 1 + 2 ^ a) ∧
      (∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ 11 → ¬ (r ∣ 1 + 2 ^ a ∧ r ∣ 1 + 11 ^ 2)) ∧
      ∃ S : Finset ℕ, 4 ≤ S.card ∧
        S ⊆ Finset.Icc 3 ((1 + 2 ^ a) * (1 + 11 ^ 2)) ∧
        (∀ p ∈ S, p.Prime ∧ p ≠ 2 ∧ p ≠ 11) ∧
        (∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ 11 → r ∣ 1 + 2 ^ a → r ∈ S) ∧
        (∀ r : ℕ, r.Prime → r ≠ 2 → r ≠ 11 → r ∣ 1 + 11 ^ 2 → r ∈ S) ∧
        (1 + 2 ^ a) * (1 + 11 ^ 2) * (∏ p ∈ S, (1 + p)) =
          2 ^ (a + 1) * 11 ^ 2 * (∏ p ∈ S, p) ∧
        (S.filter (fun t => ordCompl[2] (1 + t) = 1)).card *
          ((S.filter (fun t => ordCompl[2] (1 + t) = 1)).card + 3) ≤ 2 * (a + 1) ∧
        ∀ p ∈ S, ∀ r : ℕ, r.Prime → 3 ≤ r → r ∣ 1 + p → r = 11 ∨ r ∈ S} = ∅ := by
  apply Set.eq_empty_iff_forall_notMem.mpr
  rintro a ⟨ha, _, _, S, _, _, ps, _, _, bal, _, _⟩
  exact exclusion ha ps bal

end Core121
#print axioms Core121.exclusion

#print axioms Core121.h3_exponents_eq_empty
