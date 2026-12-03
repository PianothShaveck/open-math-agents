import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! Necessary bounds on the gap between the two largest indices in a
pair-sum collision in the increasing half of a Pascal row. -/

namespace PascalPairCollisions

private theorem choose_mono {n a b : ℕ} (hab : a ≤ b) (hb : b ≤ n / 2) :
    n.choose a ≤ n.choose b := by
  revert hb
  induction b, hab using Nat.le_induction with
  | base => intro _; rfl
  | succ b _ ih =>
    intro hb
    exact (ih (by omega)).trans (Nat.choose_le_succ_of_lt_half_left (by omega))

private theorem collision_ratio {n i j k l : ℕ} (hi : i < k) (hk : k ≤ l)
    (hl : l < j) (hj : j ≤ n / 2)
    (h : n.choose i + n.choose j = n.choose k + n.choose l) :
    n.choose j < 2 * n.choose l := by
  have h₁ := choose_mono hk (hl.le.trans hj)
  have h₂ := Nat.choose_pos (n := n) (k := i) (by omega)
  omega

private theorem growth_power {n l j : ℕ} (hj : j ≤ n) :
    ∀ b, l ≤ b → b ≤ j →
      (n - j + 1) ^ (b - l) * n.choose l ≤ j ^ (b - l) * n.choose b := by
  intro b hb
  induction b, hb using Nat.le_induction with
  | base => intro _; simp
  | succ b hb ih =>
    intro hbj
    have hstep : (n - j + 1) * n.choose b ≤ j * n.choose (b + 1) := by
      calc
        _ ≤ (n - b) * n.choose b := Nat.mul_le_mul_right _ (by omega)
        _ = (b + 1) * n.choose (b + 1) := by
          simpa only [Nat.mul_comm] using (Nat.choose_succ_right_eq n b).symm
        _ ≤ _ := Nat.mul_le_mul_right _ hbj
    rw [show b + 1 - l = (b - l) + 1 by omega, pow_succ, pow_succ]
    calc
      _ = (n - j + 1) * ((n - j + 1) ^ (b - l) * n.choose l) := by ring
      _ ≤ (n - j + 1) * (j ^ (b - l) * n.choose b) :=
        Nat.mul_le_mul_left _ (ih (by omega))
      _ = j ^ (b - l) * ((n - j + 1) * n.choose b) := by ring
      _ ≤ j ^ (b - l) * (j * n.choose (b + 1)) := Nat.mul_le_mul_left _ hstep
      _ = _ := by ring

/-- Every step from index `l` to `j` grows by at least the last adjacent factor. -/
theorem right_gap_power {n i j k l : ℕ} (hi : i < k) (hk : k ≤ l) (hl : l < j)
    (hj : j ≤ n / 2) (h : n.choose i + n.choose j = n.choose k + n.choose l) :
    (n - j + 1) ^ (j - l) < 2 * j ^ (j - l) := by
  have h₁ := growth_power (show j ≤ n by omega) j hl.le le_rfl
  have h₂ := collision_ratio hi hk hl hj h
  have hjpos : 0 < j := by omega
  have hprod : (n - j + 1) ^ (j - l) * n.choose l < (2 * j ^ (j-l)) * n.choose l := by
    calc
      _ ≤ j ^ (j - l) * n.choose j := h₁
      _ < j ^ (j - l) * (2 * n.choose l) :=
        Nat.mul_lt_mul_of_pos_left h₂ (pow_pos hjpos _)
      _ = _ := by ring
  exact Nat.lt_of_mul_lt_mul_right hprod

private theorem growth_additive {n l j : ℕ} (hj : j ≤ n / 2) :
    ∀ b, l ≤ b → b ≤ j →
      ((b : ℤ) - l) * ((n : ℤ) - b - l) * (n.choose l : ℤ) ≤
        (j : ℤ) * ((n.choose b : ℤ) - n.choose l) := by
  intro b hb
  induction b, hb using Nat.le_induction with
  | base => intro _; simp
  | succ b hb ih =>
    intro hbj
    have hn : b ≤ n := by omega
    have hstepCast : (n.choose (b+1) : ℤ) * ((b : ℤ)+1) =
        (n.choose b : ℤ) * ((n : ℤ)-b) := by
      rw [← Nat.cast_sub hn]
      exact_mod_cast Nat.choose_succ_right_eq n b
    have hstepEq : ((n : ℤ) - 2 * b - 1) * (n.choose b : ℤ) =
        ((b : ℤ) + 1) * ((n.choose (b+1) : ℤ) - n.choose b) := by
      linarith only [hstepCast]
    have hcoef : 0 ≤ (n : ℤ) - 2 * b - 1 := by omega
    have hmono : (n.choose l : ℤ) ≤ n.choose b := by
      exact_mod_cast choose_mono hb (show b ≤ n/2 by omega)
    have hdiff : 0 ≤ (n.choose (b+1) : ℤ) - n.choose b := by
      apply sub_nonneg.mpr
      exact_mod_cast Nat.choose_le_succ_of_lt_half_left (by omega : b < n/2)
    have hstep : ((n : ℤ) - 2 * b - 1) * (n.choose l : ℤ) ≤
        (j : ℤ) * ((n.choose (b+1) : ℤ) - n.choose b) := by
      calc
        _ ≤ ((n : ℤ) - 2 * b - 1) * (n.choose b : ℤ) :=
          mul_le_mul_of_nonneg_left hmono hcoef
        _ = _ := hstepEq
        _ ≤ _ := mul_le_mul_of_nonneg_right (by omega) hdiff
    push_cast
    calc
      _ = ((b : ℤ) - l) * ((n : ℤ) - b - l) * (n.choose l : ℤ) +
          ((n : ℤ) - 2 * b - 1) * (n.choose l : ℤ) := by ring
      _ ≤ (j : ℤ) * ((n.choose b : ℤ) - n.choose l) +
          (j : ℤ) * ((n.choose (b+1) : ℤ) - n.choose b) :=
        add_le_add (ih (by omega)) hstep
      _ = _ := by ring

/-- For a normalized collision with right gap `j-l`, its square is less than
`j`; the additional term improves the bound away from the centre of the row. -/
theorem right_gap_additive {n i j k l : ℕ} (hi : i < k) (hk : k ≤ l) (hl : l < j)
    (hj : j ≤ n / 2) (h : n.choose i + n.choose j = n.choose k + n.choose l) :
    (j - l) * (n - j - l) < j := by
  have h₁ := growth_additive hj j hl.le le_rfl
  have hratio : (n.choose j : ℤ) < 2 * (n.choose l : ℤ) := by
    exact_mod_cast collision_ratio hi hk hl hj h
  have hstrict : ((j : ℤ) - l) * ((n : ℤ) - j - l) * (n.choose l : ℤ) <
      (j : ℤ) * (n.choose l : ℤ) :=
    h₁.trans_lt (mul_lt_mul_of_pos_left (by omega) (by omega))
  have hp : 0 ≤ (n.choose l : ℤ) := by positivity
  have hbound := lt_of_mul_lt_mul_right hstrict hp
  have hcast : (((j - l) * (n - j - l) : ℕ) : ℤ) =
      ((j : ℤ) - l) * ((n : ℤ) - j - l) := by
    push_cast [Nat.cast_sub hl.le, Nat.cast_sub (show j ≤ n by omega),
      Nat.cast_sub (show l ≤ n-j by omega)]
    rfl
  exact_mod_cast (show (((j - l) * (n - j - l) : ℕ) : ℤ) < (j : ℤ) from hcast ▸ hbound)

end PascalPairCollisions

#print axioms PascalPairCollisions.right_gap_power
#print axioms PascalPairCollisions.right_gap_additive
