import Mathlib
namespace Erdos142AnchorBarrier
theorem ratio_cubic (s x : ℝ) (hs : 2 ≤ s) (hx : 0 ≤ x) (hxs : x ≤ s) :
    (2*s-1)^3*x^2 ≤ (s+x-1)^3*s^2 := by
  have hgap : 0 ≤ s-x := sub_nonneg.mpr hxs
  have hs1 : 0 ≤ s-1 := by linarith
  have hs2 : 0 ≤ s-2 := by linarith
  have hid :
      (s+x-1)^3*s^2-(2*s-1)^3*x^2 =
      (s-x)*((s-x)*(s-1)^3+x*(s-2)*(2*s-1)^2+s^2*x*(s-x)) := by ring
  have hn : 0 ≤ (s+x-1)^3*s^2-(2*s-1)^3*x^2 := by
    rw [hid]
    positivity
  linarith
def S : Finset ℕ := {1, 5}
theorem small_doubling :
    ((S ×ˢ S).image (fun p => p.1+p.2)).card^2 ≤ 5*S.card := by decide
theorem no_anchor :
    ∀ X ∈ S.powerset, X.Nonempty →
      ¬ (((X ×ˢ S).image (fun p => p.1+p.2)).card^9 ≤
          5*S.card^2*X.card^6) := by decide
end Erdos142AnchorBarrier
#print axioms Erdos142AnchorBarrier.ratio_cubic
#print axioms Erdos142AnchorBarrier.small_doubling
#print axioms Erdos142AnchorBarrier.no_anchor

