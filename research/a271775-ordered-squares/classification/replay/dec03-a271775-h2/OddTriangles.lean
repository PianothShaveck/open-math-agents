import Even

namespace A271775

/-- OMA witness with a prescribed difference. -/
def GoodWithGap (n d : ℕ) : Prop :=
  ∃ x y z w : ℕ,
    n = x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2 ∧ y ≤ x ∧ z ≤ y ∧ z ≤ w ∧ x - y = d

theorem GoodWithGap.good {n d : ℕ} (h : GoodWithGap n d) (hd : IsSquare d) : Good n := by
  obtain ⟨x, y, z, w, hn, hyx, hzy, hzw, hgap⟩ := h
  exact ⟨x, y, z, w, hn, hyx, hzy, hzw, hgap ▸ hd⟩

private theorem good_of_parity {n a b c d : ℕ}
    (hsum : a^2 + b^2 + c^2 + d^2 = 2*n) (hd : d ≤ 1)
    (ha : a % 2 = d % 2) (hbc : b % 2 = c % 2)
    (hab : b+d ≤ a+c) (hac : c+d ≤ a+b) : GoodWithGap n d := by
  wlog hcb : c ≤ b generalizing b c
  · exact this (by linarith) hbc.symm hac hab (by omega)
  let x := (a+d)/2
  let y := (a-d)/2
  let z := (b-c)/2
  let w := (b+c)/2
  have ha' : d ≤ a := by omega
  have hxy : x = y+d := by dsimp [x, y]; omega
  have hsa : a = x+y := by dsimp [x, y]; omega
  have hsb : b = w+z := by dsimp [w, z]; omega
  have hsc : w = c+z := by dsimp [w, z]; omega
  have hzy : z ≤ y := by dsimp [z, y]; omega
  have hzw : z ≤ w := by dsimp [z, w]; omega
  refine ⟨x, y, z, w, ?_, by omega, hzy, hzw, by omega⟩
  · rw [hsa, hsb, hsc, hxy] at hsum
    rw [hxy, hsc]
    linarith only [hsum]

private theorem sq_mod_four (a : ℕ) : a^2 % 4 = a % 2 := by
  have h : a % 4 < 4 := Nat.mod_lt _ (by decide)
  have he : a % 2 = a % 4 % 2 := by omega
  rw [Nat.pow_mod a 2 4, he]
  generalize a % 4 = r at *
  interval_cases r <;> decide

/-- A triangle on the sphere of squared radius `2*n` supplies the OMA witness
with square difference zero. -/
theorem good_odd_of_triangle {n a b c : ℕ} (hn : Odd n)
    (hsum : a^2 + b^2 + c^2 = 2*n)
    (ha : a ≤ b+c) (hb : b ≤ a+c) (hc : c ≤ a+b) : GoodWithGap n 0 := by
  have hmod : (a^2 % 4 + b^2 % 4 + c^2 % 4) % 4 = 2 := by
    obtain ⟨k, hk⟩ := hn
    omega
  simp only [sq_mod_four] at hmod
  have hcases : (a % 2 = 0 ∧ b % 2 = c % 2) ∨
      (b % 2 = 0 ∧ a % 2 = c % 2) ∨
      (c % 2 = 0 ∧ a % 2 = b % 2) := by omega
  rcases hcases with ⟨h0, hp⟩ | ⟨h0, hp⟩ | ⟨h0, hp⟩
  · exact good_of_parity (d := 0) (by linarith) (by decide) h0 hp (by omega) (by omega)
  · exact good_of_parity (d := 0) (by linarith) (by decide) h0 hp (by omega) (by omega)
  · exact good_of_parity (d := 0) (by linarith) (by decide) h0 hp (by omega) (by omega)

/-- A strict triangle on the sphere of squared radius `2*n-1` supplies the
OMA witness with square difference one. -/
theorem good_odd_of_strict_triangle {n a b c : ℕ} (hn : Odd n)
    (hsum : a^2 + b^2 + c^2 + 1 = 2*n)
    (ha : a < b+c) (hb : b < a+c) (hc : c < a+b) : GoodWithGap n 1 := by
  have hmod : (a^2 % 4 + b^2 % 4 + c^2 % 4) % 4 = 1 := by
    obtain ⟨k, hk⟩ := hn
    omega
  simp only [sq_mod_four] at hmod
  have hcases : (a % 2 = 1 ∧ b % 2 = c % 2) ∨
      (b % 2 = 1 ∧ a % 2 = c % 2) ∨
      (c % 2 = 1 ∧ a % 2 = b % 2) := by omega
  rcases hcases with ⟨h1, hp⟩ | ⟨h1, hp⟩ | ⟨h1, hp⟩
  · exact good_of_parity (d := 1) (by linarith) (by decide) h1 hp (by omega) (by omega)
  · exact good_of_parity (d := 1) (by linarith) (by decide) h1 hp (by omega) (by omega)
  · exact good_of_parity (d := 1) (by linarith) (by decide) h1 hp (by omega) (by omega)

end A271775

#print axioms A271775.good_odd_of_triangle
#print axioms A271775.good_odd_of_strict_triangle
