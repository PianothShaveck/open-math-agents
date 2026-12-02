import OMAStatements.S_oeis_a326823

open OMA.S_oeis_a326823

namespace SquareBands

/-- In a band with odd upper square, odd states climb towards that square in
    two original steps. As the positive gap decreases, an even state is reached. -/
theorem reaches_even_in_band (r n : ℕ) (lower : r^2 ≤ n) (upper : n < (r+1)^2)
    (oddSquare : (r+1)^2 % 2 = 1) :
    ∃ k, n ≤ f^[k] n ∧ f^[k] n < (r+1)^2 ∧ f^[k] n % 2 = 0 := by
  by_cases even : n % 2 = 0
  · exact ⟨0, le_rfl, upper, even⟩
  have root := (Nat.eq_sqrt'.mpr ⟨lower, upper⟩).symm
  have add_even : (n + (r+1)^2) % 2 = 0 := by omega
  have first : f n = n + (r+1)^2 := by simp [f, even, root]
  let next := (n + (r+1)^2) / 2
  have pair : f^[2] n = next := by
    change f (f n) = _
    rw [first]
    simp [f, add_even, next]
  have growing : n < next := by dsimp [next]; omega
  have below : next < (r+1)^2 := by dsimp [next]; omega
  obtain ⟨k, hk, hu, he⟩ := reaches_even_in_band r next
    (le_trans lower growing.le) below oddSquare
  refine ⟨k+2, ?_⟩
  rw [Function.iterate_add_apply, pair]
  exact ⟨le_trans growing.le hk, hu, he⟩
termination_by (r+1)^2-n
decreasing_by omega

theorem descent (n : ℕ) (hn : 5 ≤ n) (band : n.sqrt % 2 = 0) :
    ∃ k, 0 < f^[k] n ∧ f^[k] n < n := by
  let r := n.sqrt
  have lower : r^2 ≤ n := Nat.sqrt_le' _
  have upper : n < (r+1)^2 := Nat.lt_succ_sqrt' _
  have oddSquare : (r+1)^2 % 2 = 1 := by
    have hr : r % 2 = 0 := band
    simp [pow_two, Nat.mul_mod, Nat.add_mod, hr]
  have cutoff : (r+1)^2 ≤ 2*n := by
    by_cases small : r ≤ 2
    · have h : (r+1)^2 ≤ 3^2 := Nat.pow_le_pow_left (by omega) 2
      omega
    · have h : 0 ≤ (r:ℤ)-3 := by omega
      zify at lower ⊢
      nlinarith [mul_nonneg h (show 0 ≤ (r:ℤ)+1 by omega)]
  obtain ⟨k, above, below, even⟩ := reaches_even_in_band r n lower upper oddSquare
  refine ⟨1+k, ?_⟩
  rw [Function.iterate_add_apply]
  change 0 < f (f^[k] n) ∧ f (f^[k] n) < n
  rw [f, if_pos even]
  omega

#print axioms descent
end SquareBands
