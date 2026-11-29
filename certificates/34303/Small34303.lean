import OMAReductions.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1_H4_R1_H4_R2_H1_R1_H2_R1_H1_R1

/-! Small binary exponents in the 34303 branch of #78946.
Credit: @PianothShaveck. Uses the balance and valuation lemmas of the imported reductions. -/
namespace OMA.Small34303
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1 (facts path_bound tail_bound exists_child two_mul_le B_step B_anti
  B_nonneg one_add_le_B kernel_balance_one two_pow_of_no_odd_prime five_dvd_two_pow_add_one prime_dvd_prime_pow
  zleaf_form zleaf_bound)
open OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1_H2_R1 (simple_of_unique_repeated)


theorem exclude (n : ℕ) (h : Erdos1052.IsUnitaryPerfect n)
    (uniq : ∀ p : ℕ, p.Prime ∧ p≠2 ∧ p^2∣n ↔ p=17)
    (hmod : padicValNat 2 n % 4 = 2)
    (gap : ∀ p : ℕ, p.Prime → p≠2 → p≠17 → p∣n → p∉([3,5,7,13,67,2311] : List ℕ) → 3899≤p)
    (hsml : padicValNat 2 n < 30) : ¬34303∣n := by
  classical
  intro hd
  have hz : Nat.Prime 17 := by decide
  obtain ⟨hzn,hs⟩ := simple_of_unique_repeated h.2.ne' uniq
  let P := (n.primeFactors.erase 2).filter (fun r => r ∉ ({17} : Finset ℕ))
  obtain ⟨primes,E⟩ := kernel_balance_one h (Nat.mem_primeFactors.mpr ⟨hz,hzn,h.2.ne'⟩) (by decide) hs
  change ∀ p ∈ P, p.Prime ∧ p ≠ 2 at primes
  rw [Nat.factorization_def n Nat.prime_two] at E
  have mem (p : ℕ) (hp : p.Prime) (h2 : p≠2) (hz' : p≠17) (hd : p∣n) : p∈P :=
    Finset.mem_filter.mpr ⟨Finset.mem_erase.mpr ⟨h2,Nat.mem_primeFactors.mpr ⟨hp,hd,h.2.ne'⟩⟩,by simpa using hz'⟩
  have den {p} (hp : p∈P) := Nat.dvd_of_mem_primeFactors (Finset.mem_of_mem_erase (Finset.mem_filter.mp hp).1)
  have exc {p} (hp : p∈P) : p≠17 := by simpa using (Finset.mem_filter.mp hp).2

  have h343 : 34303 ∈ P := mem _ (by norm_num) (by decide) (by decide) hd
  have hK : ¬2∣17^(n.factorization 17) :=
    fun h2 => (by decide : ¬2∣17) (Nat.prime_two.dvd_of_dvd_pow h2)
  have large : 7 < padicValNat 2 n := by
    by_contra! hn
    apply OMA.R_Erdos1052_erdos_1052_R1_H2_R1_H1_R1.not_two_pow_dvd primes hK E
    have hdiv : 2^9 ∣ ∏ p ∈ P, (p+1) :=
      (by decide : (2:ℕ)^9 ∣ 34303+1).trans (Finset.dvd_prod_of_mem (fun p => p+1) h343)
    exact ((pow_dvd_pow 2 (by omega : padicValNat 2 n + 2 ≤ 9)).trans hdiv).mul_left _
  obtain ⟨_,seed,_⟩ := facts primes (prime_dvd_prime_pow (e := n.factorization 17) hz) E
  have impossible (p : ℕ) (hp : p.Prime) (h2 : p≠2) (hz' : p≠17)
      (hlt : p<3899) (out : p∉([3,5,7,13,67,2311] : List ℕ))
      (hit : p ∣ 2^(padicValNat 2 n)+1) : False :=
    (not_le_of_gt hlt) (gap p hp h2 hz' (den (seed p hp h2 (by simpa using hz') hit)) out)
  have cases_m : padicValNat 2 n = 10 ∨ padicValNat 2 n = 14 ∨ padicValNat 2 n = 18 ∨
      padicValNat 2 n = 22 ∨ padicValNat 2 n = 26 := by omega
  rcases cases_m with hh|hh|hh|hh|hh
  · exact impossible 41 (by decide) (by decide) (by decide) (by decide) (by decide) (by rw [hh]; decide)
  · exact impossible 29 (by decide) (by decide) (by decide) (by decide) (by decide) (by rw [hh]; decide)
  · exact impossible 37 (by decide) (by decide) (by decide) (by decide) (by decide) (by rw [hh]; decide)
  · exact impossible 397 (by norm_num) (by decide) (by decide) (by decide) (by decide) (by rw [hh]; decide)
  · exact impossible 53 (by decide) (by decide) (by decide) (by decide) (by decide) (by rw [hh]; decide)
end OMA.Small34303
#print axioms OMA.Small34303.exclude
