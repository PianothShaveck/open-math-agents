import Rotation
import Finite

namespace A271775

/-- The odd residue class `3 mod 5` in the open tail of A271775. -/
theorem good_odd_mod5_three {n : ℕ} (hn : Odd n) (h5 : n % 5 = 3)
    (htail : 250 < n) : Good n := by
  by_cases hs : 151 * (residueGap n)^4 ≤ 2*n
  · exact (goodWithGap_odd_mod5_three hn h5 hs).good ⟨residueGap n, by ring⟩
  · obtain ⟨k, hk⟩ := hn
    have hr : n%50 = 3 ∨ n%50 = 13 ∨ n%50 = 23 ∨ n%50 = 33 ∨ n%50 = 43 := by omega
    rcases hr with h | h | h | h | h
    · have h25 : n%25 = 3 := by omega
      simp [residueGap, h25] at hs
      have he : n = 253+50*((n-253)/50) := by omega
      have hi : (n-253)/50 < 118 := by omega
      rw [he]
      exact Certificate.finite_253 _ (Nat.zero_le _) hi
    · have h25 : n%25 = 13 := by omega
      simp [residueGap, h25] at hs
      omega
    · have h25 : n%25 = 23 := by omega
      simp [residueGap, h25] at hs
      have he : n = 273+50*((n-273)/50) := by omega
      have hi : (n-273)/50 < 1952 := by omega
      rw [he]
      exact Certificate.finite_273 _ (Nat.zero_le _) hi
    · have h25 : n%25 = 8 := by omega
      simp [residueGap, h25] at hs
      have he : n = 283+50*((n-283)/50) := by omega
      have hi : (n-283)/50 < 19 := by omega
      rw [he]
      exact Certificate.finite_283 _ (Nat.zero_le _) hi
    · have h25 : n%25 = 18 := by omega
      simp [residueGap, h25] at hs
      have he : n = 293+50*((n-293)/50) := by omega
      have hi : (n-293)/50 < 9902 := by omega
      rw [he]
      exact Certificate.finite_293 _ (Nat.zero_le _) hi

/-- The new odd cases of the tail hypothesis `oeis-a271775.R1.H2`. -/
theorem good_h2_odd_cases {n : ℕ} (hn : Odd n) (htail : 250 < n)
    (hclass : n % 5 = 3 ∨ n % 25 = 0) : Good n := by
  rcases hclass with h | h
  · exact good_odd_mod5_three hn h htail
  · exact good_odd_multiple_25 hn h

end A271775

#print axioms A271775.good_odd_mod5_three
#print axioms A271775.good_h2_odd_cases
