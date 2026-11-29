import Mathlib

namespace ExponentPacking

/-- A prime divisor of two exponents cannot accommodate a unit valuation gap. -/
theorem exclusive {a b c f g s t q : ℕ} (h : a = b + s * f)
    (h' : a = c + t * g) (gap : c = b + 1) (hq : 2 ≤ q)
    (hs : q ∣ s) (ht : q ∣ t) : False := by
  obtain ⟨v, rfl⟩ := hs
  obtain ⟨w, rfl⟩ := ht
  have e : q * (v * f) = q * (w * g) + 1 := by
    simpa only [← Nat.mul_assoc] using (show q*v*f = q*w*g+1 by omega)
  have hsum : q ∣ q * (w*g) + 1 := e ▸ dvd_mul_right q (v*f)
  have hd : q ∣ 1 := (Nat.dvd_add_iff_right (dvd_mul_right q (w*g))).mpr hsum
  have := Nat.le_of_dvd Nat.zero_lt_one hd
  omega

/-- P bounds the sorted Euler factors starting with 2; j indexes primes from zero. -/
theorem squared_product (P : ℕ → ℝ) (base : P 0 = 2)
    (rank : ∀ j : ℕ, 2 * (j : ℝ) + 3 ≤ P (j+1)) (n : ℕ) :
    (∏ j ∈ Finset.range (n+1), P j / (P j - 1))^2 ≤ 4 * (2 * (n : ℝ) + 1) := by
  induction n with
  | zero => norm_num [base]
  | succ n ih =>
    rw [Finset.prod_range_succ, mul_pow]
    have h := rank n
    have hn : (0:ℝ) ≤ n := by positivity
    have hpos : 0 < P (n+1)-1 := by linarith
    have hh : (2*(n:ℝ)+1)*(P (n+1)/(P (n+1)-1))^2 ≤ 2*n+3 := by
      rw [div_pow, ← mul_div_assoc, div_le_iff₀ (sq_pos_of_pos hpos)]
      have hmul := mul_nonneg (show 0 ≤ P (n+1)-(2*n+3) by linarith)
          (show 0 ≤ 2*P (n+1) by linarith)
      nlinarith
    push_cast
    nlinarith [mul_le_mul_of_nonneg_right ih (sq_nonneg (P (n+1)/(P (n+1)-1)))]
end ExponentPacking
#print axioms ExponentPacking.exclusive
#print axioms ExponentPacking.squared_product
