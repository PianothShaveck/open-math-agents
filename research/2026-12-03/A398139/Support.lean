import OMAStatements.S_oeis_a398139

namespace A398139Support

open OMA.S_oeis_a398139

theorem samePrimeSupport {p : ℕ} (hp : p.Prime) (m : ℕ) :
    p ∣ m * (m + 1) * (m + 2) ↔ p ∣ (m * (m + 2)) * (m * (m + 2) + 1) := by
  have h : (m * (m + 2)) * (m * (m + 2) + 1) =
      (m + 1) * (m * (m + 1) * (m + 2)) := by ring
  rw [h]
  constructor
  · exact fun h₀ => (hp.dvd_mul).mpr (Or.inr h₀)
  · intro h₀
    rcases (hp.dvd_mul).mp h₀ with h₁ | h₂
    · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right h₁ m) (m + 2)
    · exact h₂

theorem adjacentPair (m : ℕ) :
    PC (m * (m + 1) * (m + 2)) ↔ PC ((m * (m + 2)) * (m * (m + 2) + 1)) := by
  constructor <;> intro h p q hp hq hqp hd
  · exact (samePrimeSupport hq m).mp (h p q hp hq hqp ((samePrimeSupport hp m).mpr hd))
  · exact (samePrimeSupport hq m).mpr (h p q hp hq hqp ((samePrimeSupport hp m).mp hd))

theorem squareIdentity (m : ℕ) : m * (m + 2) + 1 = (m + 1) ^ 2 := by ring

theorem forcedResidue {p : ℕ} (hp : p.Prime) (hlarge : 3 ≤ p) (m : ℕ)
    (hd : p ∣ m * (m + 1) * (m + 2)) :
    m % p = 0 ∨ m % p = p - 1 ∨ m % p = p - 2 := by
  have hpos : 0 < p := hp.pos
  have hmod : m % p < p := Nat.mod_lt m hpos
  rcases ((hp.dvd_mul).mp hd) with h01 | h₂
  · rcases ((hp.dvd_mul).mp h01) with h₀ | h₁
    · exact Or.inl (Nat.mod_eq_zero_of_dvd h₀)
    · right
      left
      have h := Nat.mod_eq_zero_of_dvd h₁
      rw [Nat.add_mod, Nat.mod_eq_of_lt (by omega : 1 < p)] at h
      by_cases hlt : m % p + 1 < p
      · rw [Nat.mod_eq_of_lt hlt] at h
        omega
      · omega
  · right
    right
    have h := Nat.mod_eq_zero_of_dvd h₂
    rw [Nat.add_mod, Nat.mod_eq_of_lt (by omega : 2 < p)] at h
    by_cases hlt : m % p + 2 < p
    · rw [Nat.mod_eq_of_lt hlt] at h
      omega
    · have hsmall : m % p + 2 - p < p := by omega
      rw [Nat.mod_eq_sub_mod (by omega : p ≤ m % p + 2), Nat.mod_eq_of_lt hsmall] at h
      omega

#print axioms adjacentPair
#print axioms forcedResidue

end A398139Support
