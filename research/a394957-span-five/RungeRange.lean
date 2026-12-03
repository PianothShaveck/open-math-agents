import RungeCurveDef
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace PascalSpanFive

theorem lower_ratio {h m : ℤ} (hm : 0 < m) (hmh : h ≤ m + 3)
    (root : curve h m = 0) : 2 * h < m := by
  by_contra! hupper
  by_cases hn : h ≤ m
  · let z := m - h
    let y := 2*h - m
    have hz : 0 ≤ z := by dsimp [z]; omega
    have hy : 0 ≤ y := by dsimp [y]; omega
    have hyz : 0 < 11856*y + 11832*z := by dsimp [y,z]; omega
    have er : curve (y+z) (y+2*z) = -
        (3*y^4*z + 32*y^4 + 26*y^3*z^2 + 340*y^3*z + 624*y^3 +
         82*y^2*z^3 + 1272*y^2*z^2 + 4403*y^2*z + 4528*y^2 +
         109*y*z^4 + 1948*y*z^3 + 9465*y*z^2 + 18112*y*z +
         49*z^5 + 974*z^4 + 5651*z^3 + 13534*z^2 + (11856*y + 11832*z)) := by
      unfold curve
      ring
    have eq1 : y+z=h := by dsimp [y,z]; omega
    have eq2 : y+2*z=m := by dsimp [y,z]; omega
    have negative : curve h m < 0 := by
      rw [← eq1, ← eq2, er]
      exact neg_neg_of_pos (by positivity)
    omega
  · have cases : h=m+1 ∨ h=m+2 ∨ h=m+3 := by omega
    let y := m-1
    have hy : 0 ≤ y := by dsimp [y]; omega
    have eq : m=y+1 := by dsimp [y]; omega
    rcases cases with hc | hc | hc
    · have h' : h=y+2 := by omega
      have er : curve (y+2) (y+1) = -(29*y^4+658*y^3+5671*y^2+20762*y+23640) := by
        unfold curve
        ring
      rw [h', eq, er] at root
      exact (neg_ne_zero.mpr (by positivity)) root
    · have h' : h=y+3 := by omega
      have er : curve (y+3) (y+1) = -(26*y^4+568*y^3+4774*y^2+17792*y+23640) := by
        unfold curve
        ring
      rw [h', eq, er] at root
      exact (neg_ne_zero.mpr (by positivity)) root
    · have h' : h=y+4 := by omega
      have er : curve (y+4) (y+1) = -(23*y^4+482*y^3+3913*y^2+14422*y+20040) := by
        unfold curve
        ring
      rw [h', eq, er] at root
      exact (neg_ne_zero.mpr (by positivity)) root

private theorem upper_from_linear {h m c : ℤ}
    (hh : 0 < h) (hm : 0 < m) (hmh : h ≤ m + 3)
    (bound : 2*m-h+12 ≤ c*m) (root : curve h m = 0) : m ≤ c^4*h := by
  let d := 2*m-h+9
  have hd : 0 ≤ d := by dsimp [d]; omega
  have hcmp : d+3 ≤ c*m := by dsimp [d]; omega
  have hbound₁ : m^5 ≤ m*(m+1)*(m+2)*(m+3)*(m+4) := by
    rw [show m^5 = m*m*m*m*m by ring]
    gcongr <;> first | positivity | omega
  have hbound₂ : h*d*(d+1)*(d+2)*(d+3) ≤ (h*c^4)*(m^4) := by
    rw [show (h*c^4)*(m^4) = h*(c*m)*(c*m)*(c*m)*(c*m) by ring]
    have hcm : 0 ≤ c*m := by omega
    gcongr <;> first | positivity | omega
  have hsame : m*(m+1)*(m+2)*(m+3)*(m+4) = h*d*(d+1)*(d+2)*(d+3) := by
    exact sub_eq_zero.mp root
  have hfinal := hbound₁.trans (hsame.symm ▸ hbound₂)
  have hp : m*m^4 ≤ (c^4*h)*m^4 := by
    simpa [pow_succ', mul_comm h] using hfinal
  exact le_of_mul_le_mul_right hp (pow_pos hm 4)

theorem upper_small {h m : ℤ} (hh : 0 < h) (hm : 0 < m) (hmh : h ≤ m + 3)
    (root : curve h m = 0) : m ≤ max 11 (81*h) := by
  by_cases h12 : 12 ≤ m
  · have := upper_from_linear (c := 3) hh hm hmh (by omega) root
    norm_num at this
    exact this.trans (le_max_right ..)
  · exact (show m ≤ 11 by omega).trans (le_max_left ..)

theorem upper_large {h m : ℤ} (hh : 12 ≤ h) (hm : 0 < m) (hmh : h ≤ m + 3)
    (root : curve h m = 0) : m ≤ 16*h := by
  have := upper_from_linear (c := 2) (by omega) hm hmh (by omega) root
  norm_num at this
  exact this

private theorem cross_sign {h a b : ℤ} (hh : 2 ≤ h) (ha : 0 ≤ a) (hab : a ≤ b) :
    0 ≤ a^5 * curve h (2*h+b) - b^5 * curve h (2*h+a) := by
  have ph : 0 ≤ h := by omega
  have hb : 0 ≤ b := ha.trans hab
  have power (i : ℕ) : 0 ≤ b^i-a^i := sub_nonneg.mpr (pow_le_pow_left₀ ha hab i)
  have c4 : 0 ≤ 6*h-10 := by omega
  have c3 : 0 ≤ 56*h^2+256*h-35 := by nlinarith only [sq_nonneg h,hh]
  have c2 : 0 ≤ 136*h^3+1272*h^2+2426*h-50 := by
    nlinarith only [pow_nonneg ph 3, sq_nonneg h,hh]
  have c1 : 0 ≤ 136*h^4+1948*h^3+7488*h^2+8956*h-24 := by
    nlinarith only [pow_nonneg ph 4,pow_nonneg ph 3,sq_nonneg h,hh]
  have c0 : 0 ≤ 49*h^5+974*h^4+5651*h^3+13534*h^2+11832*h := by positivity
  have identity :
      a^5 * curve h (2*h+b) - b^5 * curve h (2*h+a) =
        (6*h-10)*a^4*b^4*(b-a) +
        (56*h^2+256*h-35)*a^3*b^3*(b^2-a^2) +
        (136*h^3+1272*h^2+2426*h-50)*a^2*b^2*(b^3-a^3) +
        (136*h^4+1948*h^3+7488*h^2+8956*h-24)*a*b*(b^4-a^4) +
        (49*h^5+974*h^4+5651*h^3+13534*h^2+11832*h)*(b^5-a^5) := by
    unfold curve
    ring
  rw [identity]
  have h1 := power 2
  have h2 := power 3
  have h3 := power 4
  have h4 := power 5
  have hs : 0 ≤ b-a := sub_nonneg.mpr hab
  positivity

theorem reject_at_crossing {h m cut : ℤ} (hh : 2 ≤ h) (hm : 0 < m) (hmh : h ≤ m + 3)
    (hcut : 2*h ≤ cut) (before : curve h cut < 0) (after : 0 < curve h (cut+1)) :
    curve h m ≠ 0 := by
  intro root
  have hstrict := lower_ratio hm hmh root
  by_cases hml : m ≤ cut
  · have bound := cross_sign hh (a := m-2*h) (b := cut-2*h) (by omega) (by omega)
    rw [show 2*h+(m-2*h) = m by ring, show 2*h+(cut-2*h) = cut by ring,
      root, mul_zero, sub_zero] at bound
    exact (not_lt_of_ge bound) (mul_neg_of_pos_of_neg (pow_pos (by omega) 5) before)
  · have bound := cross_sign hh (a := cut+1-2*h) (b := m-2*h) (by omega) (by omega)
    rw [show 2*h+(cut+1-2*h) = cut+1 by ring, show 2*h+(m-2*h) = m by ring,
      root, mul_zero, zero_sub] at bound
    have hm' : 0 < (m-2*h)^5 := pow_pos (by omega) _
    have product := mul_pos hm' after
    omega

end PascalSpanFive
