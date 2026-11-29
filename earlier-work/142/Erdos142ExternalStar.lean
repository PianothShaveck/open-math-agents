import Mathlib

/- Arithmetic certificate for the external-star obstruction.
   This is not the Erdos 142 size comparison. -/
namespace Erdos142ExternalStar

theorem star_center_cost (m r : ℝ) (hm : 3 ≤ m)
    (hr : m ≤ r) (hr' : r ≤ 2*m) :
    (r+1)^3 ≤ 4*m^2*(2*r+1-m) := by
  let h := m-3
  have hh : 0 ≤ h := by dsimp [h]; linarith
  have h1 : 0 ≤ 4*m^2*(m+1)-(m+1)^3 := by
    have he : 4*m^2*(m+1)-(m+1)^3 =
        (m+1)*(3*(m-1)^2+4*(m-1)) := by ring
    rw [he]
    have hm1 : 0 ≤ m-1 := by linarith
    have hm0 : 0 ≤ m := by linarith
    positivity
  have h2 : 0 ≤ 4*m^2*(3*m+1)-(2*m+1)^3 := by
    have he : 4*m^2*(3*m+1)-(2*m+1)^3 =
        4*h^3+28*h^2+54*h+17 := by dsimp [h]; ring
    rw [he]
    positivity
  have h3 : 0 ≤ (r-m)*(2*m-r)*(3*m+r+3) := by
    apply mul_nonneg
    · exact mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr hr')
    · linarith
  have ha := mul_nonneg (sub_nonneg.mpr hr') h1
  have hb := mul_nonneg (sub_nonneg.mpr hr) h2
  have hc := mul_nonneg (show 0 ≤ m by linarith) h3
  have hid :
      m*(4*m^2*(2*r+1-m)-(r+1)^3) =
      (2*m-r)*(4*m^2*(m+1)-(m+1)^3) +
      (r-m)*(4*m^2*(3*m+1)-(2*m+1)^3) +
      m*(r-m)*(2*m-r)*(3*m+r+3) := by ring
  have hp : 0 ≤ m*(4*m^2*(2*r+1-m)-(r+1)^3) := by
    rw [hid]
    linarith
  have hm0 : 0 < m := by linarith
  have := (nonneg_of_mul_nonneg_right hp hm0)
  linarith

theorem star_subset_cost (m r k : ℝ) (hm : 3 ≤ m)
    (hr0 : 0 ≤ r) (hr : r ≤ 2*m) (hk0 : 0 ≤ k) (hk : r-m ≤ k) :
    (r+1)^3 ≤ 4*m^2*(r+1+k) := by
  by_cases h : m ≤ r
  · have hc := star_center_cost m r hm h hr
    have hp : 0 ≤ 4*m^2*(k-(r-m)) := mul_nonneg (by positivity) (by linarith)
    nlinarith [hp]
  · have hsmall : r+1 ≤ 2*m := by linarith
    have hsquare : (r+1)^2 ≤ 4*m^2 := by nlinarith
    have hp := mul_le_mul_of_nonneg_right hsquare (show 0 ≤ r+1 by linarith)
    have hk' : 0 ≤ 4*m^2*k := by positivity
    nlinarith [hp, hk']

#print axioms star_center_cost
#print axioms star_subset_cost
end Erdos142ExternalStar
