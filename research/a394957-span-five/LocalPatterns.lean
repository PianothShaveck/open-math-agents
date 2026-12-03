import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! Polynomial equations for arbitrary short patterns of binomial collisions. -/

namespace PascalPairCollisions
namespace Pattern

def rise (x : ℤ) : ℕ → ℤ
  | 0 => 1
  | n+1 => rise x n * (x+n)

def fall (x : ℤ) : ℕ → ℤ
  | 0 => 1
  | n+1 => fall x n * (x-n)

private theorem rise_add (x : ℤ) (a b : ℕ) :
    rise x (a+b) = rise x a * rise (x+a) b := by
  induction b with
  | zero => simp [rise]
  | succ b ih =>
    change rise x (a+b)*(x+((a+b : ℕ) : ℤ)) = rise x a*(rise (x+a) b*(x+a+b))
    rw [ih,Nat.cast_add]
    ring

private theorem ratio (n i j : ℕ) (h : i+j ≤ n) :
    (n.choose (i+j) : ℤ)*rise ((i : ℤ)+1) j =
      (n.choose i : ℤ)*fall ((n : ℤ)-i) j := by
  induction j with
  | zero => simp [rise,fall]
  | succ j ih =>
    have h' : i+j ≤ n := by omega
    have step : (n.choose (i+j+1) : ℤ)*((i : ℤ)+1+j) =
        (n.choose (i+j) : ℤ)*((n : ℤ)-i-j) := by
      rw [show (i : ℤ)+1+j = ↑(i+j)+1 by push_cast; ring,
        sub_sub,← Nat.cast_add,← Nat.cast_sub h']
      exact_mod_cast Nat.choose_succ_right_eq n (i+j)
    rw [Nat.add_succ,rise,fall]
    calc
      _ = ((n.choose (i+j+1) : ℤ)*((i : ℤ)+1+j))*rise ((i : ℤ)+1) j := by ring
      _ = ((n.choose (i+j) : ℤ)*rise ((i : ℤ)+1) j)*((n : ℤ)-i-j) := by rw [step]; ring
      _ = _ := by rw [ih h']; ring

def term (s j : ℕ) (u z : ℤ) : ℤ :=
  fall (u+2*s+z) j * rise (u+j+1) (s-j)

def equation (s k l : ℕ) (u z : ℤ) : ℤ :=
  term s 0 u z + term s s u z - term s k u z - term s l u z

theorem equation_of_collision (n i s k l : ℕ) (bound : i+s ≤ n/2) (hk : k≤s) (hl : l≤s)
    (heq : n.choose i + n.choose (i+s) = n.choose (i+k)+n.choose (i+l)) :
    equation s k l (i : ℤ) ((n : ℤ)-2*((i : ℤ)+s)) = 0 := by
  let z : ℤ := n-2*((i : ℤ)+s)
  let c : ℤ := n.choose i
  let d := rise ((i : ℤ)+1) s
  have cal (j : ℕ) (hs : j≤s) :
      (n.choose (i+j) : ℤ)*d = c*term s j i z := by
    have hh : i+j≤n := by omega
    have left : ((i : ℤ)+1)+j = (i : ℤ)+j+1 := by ring
    have right : (i : ℤ)+2*s+z = (n : ℤ)-i := by dsimp [z]; ring
    change (n.choose (i+j) : ℤ)*rise ((i : ℤ)+1) s = c*term s j i z
    conv_lhs => rw [show s=j+(s-j) by omega, rise_add,left]
    unfold term
    rw [right]
    calc
      _ = ((n.choose (i+j) : ℤ)*rise ((i : ℤ)+1) j)*rise ((i : ℤ)+j+1) (s-j) := by ring
      _ = _ := by rw [ratio n i j hh]; ring
  have hcast : c + (n.choose (i+s) : ℤ) =
      (n.choose (i+k) : ℤ)+(n.choose (i+l) : ℤ) := by
    dsimp [c]
    exact_mod_cast heq
  have fact : c*equation s k l i z = 0 := by
    rw [equation,mul_sub,mul_sub,mul_add,← cal 0 (Nat.zero_le _),← cal s le_rfl,
      ← cal k hk,← cal l hl,Nat.add_zero]
    linear_combination d*hcast
  have cpos : 0 < c := by dsimp [c]; exact_mod_cast Nat.choose_pos (by omega : i ≤ n)
  exact (mul_eq_zero.mp fact).resolve_left cpos.ne'

end Pattern
end PascalPairCollisions
