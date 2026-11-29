import Mathlib.NumberTheory.Multiplicity

namespace Erdos1052Overlap

theorem quotient_factorization {x m p : ℕ} (hm : Odd m)
    (hp : p.Prime) (hpo : Odd p) (hpF : p ∣ x + 1)
    (hF : x + 1 ∣ x ^ m + 1) :
    ((x ^ m + 1) / (x + 1)).factorization p = m.factorization p := by
  let : Fact p.Prime := ⟨hp⟩
  have hpx : ¬ p ∣ x := by
    intro hx
    have h := Nat.dvd_sub hpF hx
    rw [Nat.add_sub_cancel_left] at h
    exact hp.not_dvd_one h
  have hval := padicValNat.pow_add_pow (p := p) (x := x) (y := 1)
    hpo hpF hpx hm
  simp only [one_pow] at hval
  rw [Nat.factorization_div hF, Finsupp.tsub_apply]
  simp only [Nat.factorization_def, hp]
  omega

theorem shared_divisor_dvd_odd_part {x m : ℕ} (hx : x % 2 = 0) (hm : Odd m)
    (hF : x + 1 ∣ x ^ m + 1) (k : ℕ) :
    Nat.gcd ((x ^ m + 1) / (x + 1)) ((x + 1) ^ k) ∣ m := by
  let Q := (x ^ m + 1) / (x + 1)
  have hQ : Q ≠ 0 :=
    (Nat.div_pos (Nat.le_of_dvd (by positivity) hF) (by positivity)).ne'
  have hFk : (x + 1) ^ k ≠ 0 := by positivity
  have hg : Q.gcd ((x + 1) ^ k) ≠ 0 := by simp [Nat.gcd_eq_zero_iff, hQ]
  apply (Nat.factorization_le_iff_dvd hg hm.pos.ne').mp
  intro p
  by_cases hd : p ∣ (x + 1) ^ k
  · by_cases hp : p.Prime
    · have hpF : p ∣ x + 1 := hp.dvd_of_dvd_pow hd
      have hpo : Odd p := hp.odd_of_ne_two fun he => by
        subst p
        have := Nat.mod_eq_zero_of_dvd hpF
        omega
      have hq := quotient_factorization hm hp hpo hpF hF
      rw [Nat.factorization_gcd hQ hFk]
      exact (min_le_left _ _).trans_eq hq
    · simp [Nat.factorization_eq_zero_of_not_prime _ hp]
  · rw [Nat.factorization_gcd hQ hFk]
    change min (Q.factorization p) (((x + 1) ^ k).factorization p) ≤ _
    rw [Nat.factorization_eq_zero_of_not_dvd hd, min_zero]
    exact Nat.zero_le _

/-- The part of the target gcd supported on the denominator is bounded by gcd(c,m). -/
theorem target_shared_divisor {a c : ℕ} (hm : Odd (ordCompl[2] a))
    (hF : 2 ^ (2 ^ a.factorization 2) + 1 ∣ 2 ^ a + 1) (k : ℕ) :
    Nat.gcd (Nat.gcd c ((2 ^ a + 1) / (2 ^ (2 ^ a.factorization 2) + 1)))
      ((2 ^ (2 ^ a.factorization 2) + 1) ^ k) ∣ Nat.gcd c (ordCompl[2] a) := by
  have ha : 2 ^ a = (2 ^ (2 ^ a.factorization 2)) ^ (ordCompl[2] a) := by
    rw [← pow_mul]
    exact congrArg (fun j : ℕ => (2 : ℕ) ^ j) (Nat.ordProj_mul_ordCompl_eq_self a 2).symm
  rw [ha] at hF ⊢
  apply Nat.dvd_gcd
  · exact (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_left _ _)
  · apply Dvd.dvd.trans _ (shared_divisor_dvd_odd_part _ hm hF k)
    · apply Nat.dvd_gcd
      · exact (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_right _ _)
      · exact Nat.gcd_dvd_right _ _
    · exact Nat.mod_eq_zero_of_dvd (dvd_pow_self 2 (by positivity))

/-- The shared contribution can grow without bound in the quotient arithmetic alone. -/
theorem shared_divisor_family (j : ℕ) :
    Nat.gcd (3 ^ (j + 2)) ((2 ^ (3 ^ (j + 2)) + 1) / 3) = 3 ^ (j + 2) := by
  let m : ℕ := 3 ^ (j + 2)
  have hm : Odd m := (show Odd (3 : ℕ) by decide).pow
  have hF : 2 + 1 ∣ 2 ^ m + 1 := by
    simpa only [one_pow] using hm.nat_add_dvd_pow_add_pow 2 1
  have hval := quotient_factorization hm Nat.prime_three (by decide) (by decide) hF
  change Nat.gcd m ((2 ^ m + 1) / 3) = m
  apply Nat.gcd_eq_left
  have hQ : (2 ^ m + 1) / 3 ≠ 0 :=
    (Nat.div_pos (Nat.le_of_dvd (by positivity) hF) (by decide)).ne'
  change 3 ^ (j + 2) ∣ (2 ^ m + 1) / 3
  apply (Nat.prime_three.pow_dvd_iff_le_factorization hQ).mpr
  rw [hval, Nat.factorization_pow_self Nat.prime_three]

end Erdos1052Overlap

#print axioms Erdos1052Overlap.target_shared_divisor

#print axioms Erdos1052Overlap.shared_divisor_family
