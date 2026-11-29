import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic

-- A new supplier of 8191 cannot also supply 5, 7 or 13:
-- those three primes already have suppliers in this configuration.
theorem soleEleven_supplier8191_lower_bound (p : ℕ) (hp : p.Prime)
    (hl : 34945 ≤ p) (hmod : p % 3 = 1) (hd : 8191 ∣ p + 1)
    (h5 : ¬ 5 ∣ p + 1) (h7 : ¬ 7 ∣ p + 1) (h13 : ¬ 13 ∣ p + 1) :
    262111 ≤ p := by
  have hodd := hp.odd_of_ne_two (by omega)
  obtain ⟨m, hm⟩ := hd
  by_contra! hbound
  have congr (d : ℕ) (h : 8191 % d = 1) :
      (p + 1) % d = m % d := by
    rw [hm, Nat.mul_mod, h, one_mul, Nat.mod_mod]
  have hm2 : m % 2 = 0 := by
    have h := congr 2 (by decide)
    have hp2 := Nat.odd_iff.mp hodd
    clear hm h5 h7 h13
    omega
  have hm3 : m % 3 = 2 := by
    have h := congr 3 (by decide)
    clear hm h5 h7 h13
    omega
  have hml : 4 ≤ m := by clear h5 h7 h13; omega
  have hmu : m < 32 := by clear h5 h7 h13; omega
  have hvariants : m = 8 ∨ m = 14 ∨ m = 20 ∨ m = 26 := by clear hm h5 h7 h13; omega
  rcases hvariants with h | h | h | h
  · rw [h] at hm
    change p + 1 = 65527 + 1 at hm
    have he : p = 65527 := Nat.succ.inj hm
    exact Nat.not_prime_of_dvd_of_lt (m := 7) (n := 65527) ⟨9361, by decide⟩ (by decide) (by decide) (he ▸ hp)
  · exact h7 ⟨16382, by rw [hm, h]⟩
  · exact h5 ⟨32764, by rw [hm, h]⟩
  · exact h13 ⟨16382, by rw [hm, h]⟩

#print axioms soleEleven_supplier8191_lower_bound
