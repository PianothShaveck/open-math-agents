import RungeCurve
import RungeSmall
import RungeSmallData
import RungeSieveData
import RungeApprox
import RungeTail

namespace PascalSpanFive

/-- The Runge curve associated with the `(4,0,1)` collision has no integer
point in the range induced by binomial coefficients. -/
theorem no_integer_root {h m : ℤ} (hh : 0 < h) (hm : 0 < m) (hmh : h ≤ m+3) :
    curve h m ≠ 0 := by
  by_cases hsmall : h < Sieve.start
  · apply Small.reject_small Small.cuts_ok Small.one_ok hh hm hmh
    rw [Small.count_cuts]
    exact hsmall
  · have hlo := le_of_not_gt hsmall
    by_cases hlarge : h ≤ Sieve.cutoff
    · intro root
      exact Sieve.reject_bounded hlo hlarge (Approx.close_of_root hlo hlarge hm hmh root) root
    · exact Tail.reject_tail (lt_of_not_ge hlarge) hm hmh

/-- No Pascal row has a collision of type `(4,0,1)`. -/
theorem no_doubled_span_five (n i : ℕ) (hin : i+5 ≤ n/2) :
    n.choose i + n.choose (i+5) ≠ 2*n.choose (i+4) := by
  intro heq
  obtain ⟨h,m,hh,hm,hmh,root⟩ := collision_to_curve n i hin heq
  exact no_integer_root hh hm hmh root

end PascalSpanFive

#print axioms PascalSpanFive.no_doubled_span_five
