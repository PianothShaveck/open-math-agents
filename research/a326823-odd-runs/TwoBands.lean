import Bands

open OMA.S_oeis_a326823
namespace SquareBands

/-- In the upper part of certain even-root bands, the first odd-root band either
returns above the original input in the same band, shortening its gap, or
lands in the next band where halving gives an immediate descent. -/
theorem two_band_descent (a b n : ℕ) (lower : a^2 ≤ n) (upper : n < (a+1)^2)
    (ha : 1 ≤ a) (haOdd : (a+2)^2 % 2 = 1) (hbOdd : (b+1)^2 % 2 = 1)
    (enter : b^2 ≤ n+(a+1)^2) (ceiling : 2*(a+1)^2 ≤ (b+1)^2)
    (exit_bound : (b+1)^2 ≤ 2*(a+2)^2) (short : (a+2)^2 ≤ 2*a^2) :
    ∃ k, 0 < f^[k] n ∧ f^[k] n < a^2 := by
  have ha2 : 1 ≤ a^2 := Nat.one_le_pow _ _ ha
  have growth : (a+1)^2 ≤ (a+2)^2 := Nat.pow_le_pow_left (by omega) _
  by_cases hn : n % 2 = 0
  · refine ⟨1, ?_⟩
    change 0 < f n ∧ f n < a^2
    rw [f, if_pos hn]
    omega
  have root := (Nat.eq_sqrt'.mpr ⟨lower, upper⟩).symm
  have add : f n = n+(a+1)^2 := by simp [f, hn, root]
  obtain ⟨k, ge, lt, even⟩ := reaches_even_in_band b (f n) (by rwa [add])
    (by rw [add]; omega) hbOdd
  let x := f^[k] (f n)
  let m := x/2
  have hx : f x = m := by
    change x%2=0 at even
    unfold f
    rw [if_pos even]
  have path : f^[1+k+1] n = m := by
    rw [Function.iterate_add_apply, Function.iterate_add_apply]
    exact hx
  change f n ≤ x at ge
  change x < (b+1)^2 at lt
  change x%2=0 at even
  rw [add] at ge
  have bigger : n < m := by dsimp [m]; omega
  have cap : m < (a+2)^2 := by dsimp [m]; omega
  by_cases inner : m < (a+1)^2
  · obtain ⟨j, h⟩ := two_band_descent a b m (by omega) inner ha haOdd hbOdd
      (by omega) ceiling exit_bound short
    refine ⟨j+(1+k+1), ?_⟩
    rwa [Function.iterate_add_apply, path]
  · obtain ⟨j, high, low, parity⟩ := reaches_even_in_band (a+1) m (by omega)
      (by simpa [Nat.add_assoc] using cap) (by simpa [Nat.add_assoc] using haOdd)
    refine ⟨(1+j)+(1+k+1), ?_⟩
    rw [Function.iterate_add_apply, path, Function.iterate_add_apply]
    change 0 < f (f^[j] m) ∧ f (f^[j] m) < a^2
    rw [f, if_pos parity]
    change f^[j] m < (a+2)^2 at low
    omega
termination_by (a+1)^2 - n
decreasing_by omega

#print axioms two_band_descent
end SquareBands
