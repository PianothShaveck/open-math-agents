import LocalPatterns
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.GCongr

namespace PascalPairCollisions
namespace Pattern

private def cubic {R : Type} [Ring R] (a b c d x : R) : R :=
  -a*x^3+b*x^2+c*x+d

private theorem cross_cubic {a b c d u v : ℤ} (ha : 0 ≤ a) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hu : 0 ≤ u) (huv : u ≤ v) :
    0 ≤ v^2*cubic a b c d u - u^2*cubic a b c d v := by
  have hv := hu.trans huv
  have gap : 0 ≤ v-u := sub_nonneg.mpr huv
  have sq : 0 ≤ v^2-u^2 := sub_nonneg.mpr (pow_le_pow_left₀ hu huv 2)
  have eq : v^2*cubic a b c d u - u^2*cubic a b c d v =
      a*u^2*v^2*(v-u)+c*u*v*(v-u)+d*(v^2-u^2) := by unfold cubic; ring
  rw [eq]
  positivity

private theorem cubic_cut {a b c d u cut : ℤ} (ha : 0 ≤ a) (hc : 0 ≤ c) (hd : 0 < d)
    (hu : 0 ≤ u) (hc0 : 0 ≤ cut)
    (before : 0 < cubic a b c d cut) (after : cubic a b c d (cut+1) < 0) :
    cubic a b c d u ≠ 0 := by
  intro root
  have hu' : 0 < u := by
    rcases eq_or_lt_of_le hu with h | h
    · rw [← h] at root
      simp [cubic] at root
      omega
    · exact h
  have hp := pow_pos hu' 2
  by_cases side : u ≤ cut
  · have hs := cross_cubic (b := b) ha hc hd.le hu side
    rw [root,mul_zero,zero_sub] at hs
    have := mul_pos hp before
    omega
  · have hs := cross_cubic (b := b) ha hc hd.le (u := cut+1) (v := u) (by omega) (by omega)
    rw [root,mul_zero,sub_zero] at hs
    exact (not_lt_of_ge hs) (mul_neg_of_pos_of_neg hp after)

private theorem half_quad (z k : ℤ) (hz : 0 ≤ z) (hk : 0 ≤ k) :
    ∃ q : ℤ, 0 ≤ q ∧ 2*q=z^2+(2*k+1)*z := by
  let r := z/2
  have hr : 0 ≤ r := by dsimp [r]; omega
  have hz' : z=2*r ∨ z=2*r+1 := by dsimp [r]; omega
  rcases hz' with even | odd
  · refine ⟨r*(z+2*k+1), by positivity, ?_⟩
    linear_combination -(z+2*k+1)*even
  · refine ⟨z*(r+k+1), by positivity, ?_⟩
    linear_combination -z*odd

private theorem cast_cubic (a b c d u : ℤ) :
    ((cubic a b c d u : ℤ) : ℚ) = cubic (a : ℚ) (b : ℚ) (c : ℚ) (d : ℚ) (u : ℚ) := by
  simp [cubic]

/-- Distinct inner indices at offsets one and four never collide with offsets zero and five. -/
theorem no_131 (n i : ℕ) (hin : i+5 ≤ n/2) :
    n.choose i + n.choose (i+5) ≠ n.choose (i+1) + n.choose (i+4) := by
  intro heq
  let u : ℤ := i
  let z : ℤ := n-2*(u+5)
  have hu : 0 ≤ u := by dsimp [u]; positivity
  have hz : 0 ≤ z := by dsimp [z,u]; omega
  have eq : equation 5 1 4 u z = 0 :=
    equation_of_collision n i 5 1 4 hin (by decide) (by decide) heq
  let b := 2*z^2+14*z-24
  let c := 2*z^3+36*z^2+166*z+28
  let d := z^4+24*z^3+201*z^2+634*z+360
  have formula : equation 5 1 4 u z = (2*u+z+11)*cubic 4 b c d u := by
    norm_num [equation,term,rise,fall,cubic,b,c,d]
    ring
  rw [formula] at eq
  have root := (mul_eq_zero.mp eq).resolve_left (show 2*u+z+11 ≠ 0 by omega)
  obtain ⟨q,hq0,hq⟩ := half_quad z 4 hz (by decide)
  have qrat : (q : ℚ) = ((z : ℚ)^2+9*z)/2 := by
    have hcast : 2*(q : ℚ) = (z : ℚ)^2+9*z := by exact_mod_cast hq
    linarith
  have zrat : 0 ≤ (z : ℚ) := by exact_mod_cast hz
  have p0 : ((cubic 4 b c d (q+3) : ℤ) : ℚ) =
      (z : ℚ)^4+20*(z : ℚ)^3+125*(z : ℚ)^2+250*(z : ℚ)+120 := by
    rw [cast_cubic]
    simp only [b,c,d,Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,qrat]
    unfold cubic
    ring
  have p1 : ((cubic 4 b c d (q+3+1) : ℤ) : ℚ) = -8*((z : ℚ)+3)*((z : ℚ)+7) := by
    rw [cast_cubic]
    simp only [b,c,d,Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,qrat]
    unfold cubic
    ring
  have pb : (0 : ℚ) < ((cubic 4 b c d (q+3) : ℤ) : ℚ) := by rw [p0]; positivity
  have pa : ((cubic 4 b c d (q+3+1) : ℤ) : ℚ) < 0 := by
    rw [p1]
    have : 0 < 8*((z : ℚ)+3)*((z : ℚ)+7) := by positivity
    linarith
  exact cubic_cut (by decide) (by dsimp [c]; positivity) (by dsimp [d]; positivity) hu
    (show 0 ≤ q+3 by omega) (by exact_mod_cast pb) (by exact_mod_cast pa) root

/-- Distinct inner indices at offsets two and three never collide with offsets zero and five. -/
theorem no_212 (n i : ℕ) (hin : i+5 ≤ n/2) :
    n.choose i + n.choose (i+5) ≠ n.choose (i+2) + n.choose (i+3) := by
  intro heq
  let u : ℤ := i
  let z : ℤ := n-2*(u+5)
  have hu : 0 ≤ u := by dsimp [u]; positivity
  have hz : 0 ≤ z := by dsimp [z,u]; omega
  have eq : equation 5 2 3 u z = 0 :=
    equation_of_collision n i 5 2 3 hin (by decide) (by decide) heq
  let b := 3*z^2+21*z-42
  let c := 3*z^3+60*z^2+303*z+108
  let d := z^4+29*z^3+296*z^2+1144*z+960
  have formula : equation 5 2 3 u z = (2*u+z+11)*cubic 6 b c d u := by
    norm_num [equation,term,rise,fall,cubic,b,c,d]
    ring
  rw [formula] at eq
  have root := (mul_eq_zero.mp eq).resolve_left (show 2*u+z+11 ≠ 0 by omega)
  obtain ⟨q,hq0,hq⟩ := half_quad z 4 hz (by decide)
  have qrat : (q : ℚ) = ((z : ℚ)^2+9*z)/2 := by
    have hcast : 2*(q : ℚ) = (z : ℚ)^2+9*z := by exact_mod_cast hq
    linarith
  have zrat : 0 ≤ (z : ℚ) := by exact_mod_cast hz
  have p0 : ((cubic 6 b c d (q+4) : ℤ) : ℚ) =
      ((z : ℚ)+2)*((z : ℚ)+3)*((z : ℚ)+7)*((z : ℚ)+8) := by
    rw [cast_cubic]
    simp only [b,c,d,Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,qrat]
    unfold cubic
    ring
  have p1 : ((cubic 6 b c d (q+4+1) : ℤ) : ℚ) =
      -((z : ℚ)+4)*((z : ℚ)+5)^2*((z : ℚ)+6)/2 := by
    rw [cast_cubic]
    simp only [b,c,d,Int.cast_add,Int.cast_sub,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,qrat]
    unfold cubic
    ring
  have pb : (0 : ℚ) < ((cubic 6 b c d (q+4) : ℤ) : ℚ) := by rw [p0]; positivity
  have pa : ((cubic 6 b c d (q+4+1) : ℤ) : ℚ) < 0 := by
    rw [p1]
    have h5 : 0 < (z : ℚ)+5 := by linarith
    have : 0 < ((z : ℚ)+4)*((z : ℚ)+5)^2*((z : ℚ)+6)/2 :=
      div_pos (mul_pos (mul_pos (by linarith) (pow_pos h5 2)) (by linarith)) (by norm_num)
    linarith
  exact cubic_cut (by decide) (by dsimp [c]; positivity) (by dsimp [d]; positivity) hu
    (show 0 ≤ q+4 by omega) (by exact_mod_cast pb) (by exact_mod_cast pa) root

end Pattern
end PascalPairCollisions

#print axioms PascalPairCollisions.Pattern.no_131
#print axioms PascalPairCollisions.Pattern.no_212
