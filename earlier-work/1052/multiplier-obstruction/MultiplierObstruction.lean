import Mathlib.NumberTheory.PrimesCongruentOne
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

open scoped BigOperators

namespace Erdos1052Multiplier

/-- For arbitrarily large admissible primes, neither the unit multiplier nor any
bounded positive multiplier can give a prime, at any positive height. -/
theorem finite_multiplier_obstruction (B H : ℕ) :
    ∃ q : ℕ, q.Prime ∧ max 5000 H < q ∧ q % 24 = 1 ∧
      ∀ j t : ℕ, 0 < j → t ≤ B → ¬ (4 * (3 * t + 1) * q ^ j + 1).Prime := by
  let P := ∏ t ∈ Finset.range (B + 1), (4 * (3 * t + 1) + 1 : ℕ)
  have hP : P ≠ 0 := by
    apply Finset.prod_ne_zero_iff.mpr
    intro t _
    omega
  obtain ⟨q, hq, hqgt, hmod⟩ :=
    Nat.exists_prime_gt_modEq_one (k := 24 * P) (max 5000 H)
      (Nat.mul_ne_zero (by decide) hP)
  have h24 : q % 24 = 1 := by
    have h := hmod.of_dvd (dvd_mul_right 24 P)
    exact h
  refine ⟨q, hq, hqgt, h24, ?_⟩
  intro j t hj ht hprime
  let m := 4 * (3 * t + 1)
  have hdivP : m + 1 ∣ P := by
    exact Finset.dvd_prod_of_mem _ (Finset.mem_range.mpr (by omega : t < B + 1))
  have hmq : q ≡ 1 [MOD m + 1] :=
    hmod.of_dvd (hdivP.trans (dvd_mul_left P 24))
  have hcong : m * q ^ j + 1 ≡ m + 1 [MOD m + 1] := by
    simpa only [one_pow, mul_one] using ((hmq.pow j).mul_left m).add_right 1
  have hd : m + 1 ∣ m * q ^ j + 1 :=
    Nat.modEq_zero_iff_dvd.mp (hcong.trans (Nat.modEq_zero_iff_dvd.mpr (dvd_refl _)))
  have hm : 0 < m := by dsimp [m]; omega
  have hqpow : 1 < q ^ j := one_lt_pow₀ hq.one_lt (Nat.ne_of_gt hj)
  have hlt : m + 1 < m * q ^ j + 1 := by
    have h := Nat.mul_lt_mul_of_pos_left hqpow hm
    simpa using (Nat.add_lt_add_right h 1)
  rcases (Nat.dvd_prime hprime).mp hd with heq | heq
  · omega
  · exact hlt.ne heq

end Erdos1052Multiplier
