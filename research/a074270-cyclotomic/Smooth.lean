import Mathlib.NumberTheory.Harmonic.Bounds
import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
import Mathlib.Data.Nat.Factorization.Induction
import Mathlib.Tactic

open Finset Polynomial

namespace CyclotomicSmooth

theorem totient_mul_le (a b : ℕ) : (a*b).totient ≤ a * b.totient := by
  induction a using induction_on_primes with
  | zero => simp
  | one => simp
  | prime_mul p a hp ih =>
    rw [Nat.mul_assoc, Nat.mul_assoc]
    have h : (p * (a*b)).totient ≤ p * (a*b).totient := by
      by_cases h : p ∣ a*b
      · rw [Nat.totient_mul_of_prime_of_dvd hp h]
      · rw [Nat.totient_mul_of_prime_of_not_dvd hp h]
        exact Nat.mul_le_mul_right _ (Nat.sub_le ..)
    exact h.trans (Nat.mul_le_mul_left _ ih)

theorem harmonic_factorial (n : ℕ) :
    (harmonic n : ℝ) * n.factorial.totient ≤ n.factorial := by
  let F := n.factorial
  have hF : F ≠ 0 := (Nat.factorial_pos n).ne'
  have hsub : Icc 1 n ⊆ F.divisors := by
    intro i hi
    exact Nat.mem_divisors.mpr ⟨Nat.dvd_factorial (mem_Icc.mp hi).1 (mem_Icc.mp hi).2, hF⟩
  have hpoint (i : ℕ) (hi : i ∈ Icc 1 n) :
      (i : ℝ)⁻¹ * F.totient ≤ ((F / i).totient : ℝ) := by
    have hd := Nat.dvd_of_mem_divisors (hsub hi)
    have hz : (0 : ℝ) < i := by exact_mod_cast (mem_Icc.mp hi).1
    have hh := totient_mul_le i (F / i)
    rw [Nat.mul_div_cancel' hd] at hh
    rw [← div_eq_inv_mul, div_le_iff₀ hz, mul_comm]
    exact_mod_cast hh
  have hs : (∑ i ∈ Icc 1 n, (F / i).totient) ≤ F := calc
    _ ≤ ∑ i ∈ F.divisors, (F / i).totient :=
      sum_le_sum_of_subset_of_nonneg hsub (by simp)
    _ = _ := (Nat.sum_div_divisors F Nat.totient).trans (Nat.sum_totient F)
  simp only [harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast, sum_mul]
  exact (sum_le_sum hpoint).trans (by exact_mod_cast hs)

theorem small_totient (C : ℕ) : ∃ m : ℕ, 0 < m ∧ C * m.totient ≤ m := by
  let N := ⌊Real.exp C⌋₊
  have h : (C : ℝ) ≤ (harmonic N : ℝ) := by
    simpa [N] using log_le_harmonic_floor (Real.exp C) (Real.exp_pos _).le
  refine ⟨N.factorial, Nat.factorial_pos _, ?_⟩
  exact_mod_cast (mul_le_mul_of_nonneg_right h (Nat.cast_nonneg N.factorial.totient)).trans
    (harmonic_factorial N)

theorem binomial_smooth (k : ℕ) (hk : 0 < k) :
    ∃ m : ℕ, 0 < m ∧ ∀ b : ℕ, 2 ≤ b → ∀ p : ℕ, p.Prime →
      (p : ℤ) ∣ (b : ℤ) ^ (m*k) - 1 → p ≤ b^m := by
  obtain ⟨m, hm, hthin⟩ := small_totient (2*k)
  refine ⟨m, hm, ?_⟩
  intro b hb p hp hd
  have he := congrArg (Polynomial.eval (b : ℤ))
    (prod_cyclotomic_eq_X_pow_sub_one (Nat.mul_pos hm hk) ℤ)
  simp only [eval_prod, eval_sub, eval_pow, eval_X, eval_one] at he
  rw [← he] at hd
  obtain ⟨d,hd,hpdiv⟩ := (Prime.dvd_finsetProd_iff (Nat.prime_iff_prime_int.mp hp) _).mp hd
  have hφ := Nat.le_of_dvd (Nat.totient_pos.mpr (Nat.mul_pos hm hk))
    (Nat.totient_dvd_of_dvd (Nat.dvd_of_mem_divisors hd))
  have hφ' : 2 * d.totient ≤ m := calc
    _ ≤ 2 * (m*k).totient := Nat.mul_le_mul_left 2 hφ
    _ ≤ 2 * (k * m.totient) := by rw [Nat.mul_comm m k]; gcongr; exact totient_mul_le k m
    _ ≤ m := by simpa [Nat.mul_assoc] using hthin
  have hpos := cyclotomic_pos' d (show (1:ℤ) < b by omega)
  have hh := Int.le_of_dvd hpos hpdiv
  have hreal := cyclotomic_eval_le_add_one_pow_totient (show (1:ℝ) < b by exact_mod_cast hb) d
  have map := cyclotomic.eval_apply (b : ℤ) d (Int.castRingHom ℝ)
  simp only [Int.coe_castRingHom, Int.cast_natCast] at map
  rw [map] at hreal
  have hb' : b+1 ≤ b^2 := by nlinarith
  have hfinal : p ≤ (b+1)^d.totient := by
    have hu : (eval (b:ℤ) (cyclotomic d ℤ)) ≤ ((b+1:ℕ):ℤ)^d.totient := by
      exact_mod_cast hreal
    exact_mod_cast hh.trans hu
  calc p ≤ (b+1)^d.totient := hfinal
       _ ≤ (b^2)^d.totient := Nat.pow_le_pow_left hb' _
       _ = b^(2*d.totient) := (pow_mul ..).symm
       _ ≤ b^m := Nat.pow_le_pow_right (by omega) hφ'

theorem all_orders (k : ℕ) (hk : 0 < k) :
    ∃ m : ℕ, 0 < m ∧ ∀ b : ℕ, 2 ≤ b → ∀ d : ℕ, d ∣ k →
      0 < (cyclotomic d ℤ).eval ((b:ℤ)^m) ∧
      ∀ p : ℕ, p.Prime → (p:ℤ) ∣ (cyclotomic d ℤ).eval ((b:ℤ)^m) → p ≤ b^m := by
  obtain ⟨m,hm,hbase⟩ := binomial_smooth k hk
  refine ⟨m,hm,?_⟩
  intro b hb d hd
  have hx : (1:ℤ) < (b:ℤ)^m :=
    one_lt_pow₀ (by exact_mod_cast hb) hm.ne'
  refine ⟨cyclotomic_pos' _ hx, ?_⟩
  intro p hp hpd
  apply hbase b hb p hp
  obtain ⟨q,hq⟩ := cyclotomic.dvd_X_pow_sub_one d ℤ
  have he := congrArg (eval ((b:ℤ)^m)) hq
  simp only [eval_sub,eval_pow,eval_X,eval_one,eval_mul] at he
  have hv : (p:ℤ) ∣ ((b:ℤ)^m)^d-1 := he ▸ dvd_mul_of_dvd_left hpd _
  rw [pow_mul]
  obtain ⟨j,rfl⟩ := hd
  rw [pow_mul]
  exact hv.trans (sub_one_dvd_pow_sub_one _ _)

theorem sequence_defined (d : ℕ) (hd : 0 < d) (threshold : ℕ) :
    ∃ X : ℕ, threshold < X ∧ (cyclotomic d ℤ).eval (X:ℤ) ≠ 0 ∧
      ∀ p : ℕ, p.Prime → (p:ℤ) ∣ (cyclotomic d ℤ).eval (X:ℤ) → p ≤ X := by
  obtain ⟨m,hm,h⟩ := all_orders d hd
  let b := threshold+2
  obtain ⟨hpos,hs⟩ := h b (by dsimp [b]; omega) d dvd_rfl
  refine ⟨b^m, lt_of_lt_of_le (by dsimp [b]; omega : threshold < b)
    (Nat.le_self_pow hm.ne' _), ?_, ?_⟩
  · exact_mod_cast hpos.ne'
  · simpa only [Nat.cast_pow] using hs

#print axioms sequence_defined
end CyclotomicSmooth
