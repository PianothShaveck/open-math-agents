import RungeCurveDef
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! The integral equation for the Pascal collision of type `(4,0,1)`. -/

namespace PascalSpanFive

theorem collision_to_curve (n i : ℕ) (hin : i + 5 ≤ n / 2)
    (heq : n.choose i + n.choose (i + 5) = 2 * n.choose (i + 4)) :
    ∃ h m : ℤ, 0 < h ∧ 0 < m ∧ h ≤ m + 3 ∧ curve h m = 0 := by
  let c (j : ℕ) : ℤ := n.choose (i + j)
  let X : ℤ := i
  let N : ℤ := n
  have step (j : ℕ) (hj : j ≤ 4) :
      c (j + 1) * (X + j + 1) = c j * (N - X - j) := by
    change (n.choose (i + (j + 1)) : ℤ) * ((i : ℤ) + j + 1) =
      (n.choose (i+j) : ℤ) * ((n : ℤ) - i - j)
    rw [← Nat.add_assoc, sub_sub, ← Nat.cast_add, ← Nat.cast_sub (by omega : i+j ≤ n)]
    exact_mod_cast Nat.choose_succ_right_eq n (i+j)
  have pos0 : 0 < c 0 := by
    change 0 < (n.choose (i + 0) : ℤ)
    exact_mod_cast Nat.choose_pos (by omega : i+0 ≤ n)
  have h4 : 0 < c 4 := by
    change 0 < (n.choose (i + 4) : ℤ)
    exact_mod_cast Nat.choose_pos (by omega : i+4 ≤ n)
  have hjoin : c 0 + c 5 = 2 * c 4 := by
    change (n.choose (i+0) : ℤ) + (n.choose (i+5) : ℤ) = 2 * (n.choose (i+4) : ℤ)
    simp only [Nat.add_zero]
    exact_mod_cast heq
  have hlast : c 0 * (X + 5) = c 4 * (3 * X + 14 - N) := by
    have h := step 4 (by decide)
    change c 5 * (X + 4 + 1) = c 4 * (N - X - 4) at h
    calc
      _ = (2 * c 4 - c 5) * (X + 5) := by rw [show c 0 = 2 * c 4 - c 5 by omega]
      _ = _ := by linarith only [h]
  have hfirst :
      c 4 * ((X+1)*(X+2)*(X+3)*(X+4)) = c 0 * ((N-X)*(N-X-1)*(N-X-2)*(N-X-3)) := by
    have h0 := step 0 (by decide)
    have h1 := step 1 (by decide)
    have h2 := step 2 (by decide)
    have h3 := step 3 (by decide)
    change c 1 * (X+0+1) = c 0 * (N-X-0) at h0
    change c 2 * (X+1+1) = c 1 * (N-X-1) at h1
    change c 3 * (X+2+1) = c 2 * (N-X-2) at h2
    change c 4 * (X+3+1) = c 3 * (N-X-3) at h3
    have e0 : c 1 * (X+1) = c 0 * (N-X) := by simpa using h0
    have e1 : c 2 * (X+2) = c 1 * (N-X-1) := by rwa [show X+2 = X+1+1 by ring]
    have e2 : c 3 * (X+3) = c 2 * (N-X-2) := by rwa [show X+3 = X+2+1 by ring]
    have e3 : c 4 * (X+4) = c 3 * (N-X-3) := by rwa [show X+4 = X+3+1 by ring]
    calc
      _ = (c 4 * (X+4)) * ((X+1)*(X+2)*(X+3)) := by ring
      _ = (c 3 * (X+3)) * ((X+1)*(X+2)*(N-X-3)) := by rw [e3]; ring
      _ = (c 2 * (X+2)) * ((X+1)*(N-X-2)*(N-X-3)) := by rw [e2]; ring
      _ = (c 1 * (X+1)) * ((N-X-1)*(N-X-2)*(N-X-3)) := by rw [e1]; ring
      _ = _ := by rw [e0]; ring
  have hi5 : 0 < X + 5 := by dsimp [X]; omega
  have hp := mul_pos pos0 hi5
  rw [hlast] at hp
  have hh : 0 < 3*X+14-N := (pos_of_mul_pos_right hp h4.le)
  refine ⟨3*X+14-N, X+1, hh, by dsimp [X]; omega, ?_, ?_⟩
  · dsimp [X,N]
    omega
  · have eq :
        c 0 * ((X+1)*(X+2)*(X+3)*(X+4)*(X+5)) =
          c 0 * ((3*X+14-N)*(N-X)*(N-X-1)*(N-X-2)*(N-X-3)) := by
      calc
        _ = (c 0 * (X+5)) * ((X+1)*(X+2)*(X+3)*(X+4)) := by ring
        _ = (3*X+14-N) * (c 4 * ((X+1)*(X+2)*(X+3)*(X+4))) := by rw [hlast]; ring
        _ = _ := by rw [hfirst]; ring
    have e := mul_left_cancel₀ pos0.ne' eq
    unfold curve
    dsimp only
    linarith only [e]

end PascalSpanFive
