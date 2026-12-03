import LegendreThreeSquares

namespace A271775

/-- The witness predicate of OMA's A271775 statement. -/
def Good (n : ℕ) : Prop :=
  ∃ x y z w : ℕ,
    n = x ^ 2 + y ^ 2 + z ^ 2 + w ^ 2 ∧ y ≤ x ∧ z ≤ y ∧ z ≤ w ∧ IsSquare (x - y)

def ThreeSquaresSuffices : Prop :=
  ∀ n : ℕ, (∀ j u : ℕ, n ≠ 4 ^ j * (8 * u + 7)) →
    ∃ a b c : ℕ, a ^ 2 + b ^ 2 + c ^ 2 = n

private theorem ordered_three {n : ℕ} (h : ∃ a b c : ℕ, a ^ 2 + b ^ 2 + c ^ 2 = n) :
    ∃ a b c : ℕ, a ^ 2 + b ^ 2 + c ^ 2 = n ∧ c ≤ b ∧ b ≤ a := by
  obtain ⟨a, b, c, h⟩ := h
  rcases le_total a b with hab | hba <;>
    rcases le_total a c with hac | hca <;>
    rcases le_total b c with hbc | hcb
  all_goals
    first
    | exact ⟨a, b, c, h, by omega, by omega⟩
    | exact ⟨a, c, b, by linarith, by omega, by omega⟩
    | exact ⟨b, a, c, by linarith, by omega, by omega⟩
    | exact ⟨b, c, a, by linarith, by omega, by omega⟩
    | exact ⟨c, a, b, by linarith, by omega, by omega⟩
    | exact ⟨c, b, a, by linarith, by omega, by omega⟩

theorem good_sixteen_mul {n : ℕ} (h : Good n) : Good (16 * n) := by
  obtain ⟨x, y, z, w, hn, hyx, hzy, hzw, r, hr⟩ := h
  refine ⟨4*x, 4*y, 4*z, 4*w, ?_, by omega, by omega, by omega, 2*r, ?_⟩
  · rw [hn]
    ring
  · have hs : 4*x - 4*y = 4*(x-y) := by omega
    rw [hs, hr]
    ring

private theorem good_double {m : ℕ}
    (h : ∃ a b c : ℕ, a ^ 2 + b ^ 2 + c ^ 2 = m) : Good (2*m) := by
  obtain ⟨a, b, c, hsum, hcb, hba⟩ := ordered_three h
  refine ⟨a, a, b-c, b+c, ?_, le_rfl, by omega, by omega, 0, by simp⟩
  have hb : b = (b-c) + c := by omega
  calc
    2*m = 2*a^2 + 2*b^2 + 2*c^2 := by linarith
    _ = a^2 + a^2 + (b-c)^2 + (b+c)^2 := by
      conv_lhs => rw [hb]
      conv_rhs => rw [show b+c = (b-c)+2*c by omega]
      ring

private theorem not_exception {n : ℕ} (h4 : n % 4 ≠ 0) (h8 : n % 8 ≠ 7) :
    ∀ j u : ℕ, n ≠ 4 ^ j * (8*u+7) := by
  intro j u heq
  cases j with
  | zero =>
    simp at heq
    omega
  | succ j =>
    rw [pow_succ, mul_assoc, mul_comm 4, ← mul_assoc, mul_comm _ 4] at heq
    omega

private theorem sq_residue (a : ℕ) :
    a ^ 2 % 8 = 0 ∨ a ^ 2 % 8 = 4 ∨ (a ^ 2 % 8 = 1 ∧ a % 2 = 1) := by
  have h : a % 8 < 8 := Nat.mod_lt _ (by decide)
  have he : a % 2 = a % 8 % 2 := by omega
  rw [Nat.pow_mod a 2 8, he]
  generalize a % 8 = r at *
  interval_cases r <;> decide

private theorem order_residue3 {a b c u : ℕ} (h : a^2 + b^2 + c^2 = 32*u+27) :
    a % 2 = 1 ∧ b % 2 = 1 ∧ c % 2 = 1 := by
  have hmod : (a^2 % 8 + b^2 % 8 + c^2 % 8) % 8 = 3 := by omega
  rcases sq_residue a with ha | ha | ha <;>
    rcases sq_residue b with hb | hb | hb <;>
    rcases sq_residue c with hc | hc | hc <;> omega

private theorem positive_residue6 {a b c u : ℕ} (h : a^2 + b^2 + c^2 = 8*u+6) : 0 < c := by
  by_contra hc
  have hc0 : c = 0 := by omega
  simp [hc0] at h
  have hmod : (a^2 % 8 + b^2 % 8) % 8 = 6 := by omega
  rcases sq_residue a with ha | ha | ha <;>
    rcases sq_residue b with hb | hb | hb <;> omega

private theorem good_exception_even_base (legendre : ThreeSquaresSuffices) (u : ℕ) :
    Good (2 * (8*u+7)) := by
  obtain ⟨a, b, c, hsum, hcb, hba⟩ :=
    ordered_three (legendre (32*u+27) (not_exception (by omega) (by omega)))
  obtain ⟨ha, hb, hc⟩ := order_residue3 hsum
  let x := (a+1)/2
  let y := (a-1)/2
  let z := (b-c)/2
  let w := (b+c)/2
  have hgap : x - y = 1 := by dsimp [x, y]; omega
  have hyx : y ≤ x := by dsimp [x, y]; omega
  have hzy : z ≤ y := by dsimp [z, y]; omega
  have hzw : z ≤ w := by dsimp [z, w]; omega
  have hsa : a = x + y := by dsimp [x, y]; omega
  have hsb : b = w + z := by dsimp [w, z]; omega
  have hsc : w = c + z := by dsimp [w, z]; omega
  have hxy : x = y + 1 := by omega
  refine ⟨x, y, z, w, ?_, hyx, hzy, hzw, 1, by simpa using hgap⟩
  rw [hsa, hsb, hsc, hxy] at hsum
  rw [hxy, hsc]
  linarith only [hsum]

private theorem good_exception_odd_base (legendre : ThreeSquaresSuffices) (u : ℕ) :
    Good (2 * (4 * (8*u+7))) := by
  obtain ⟨a, b, c, hsum, hcb, hba⟩ :=
    ordered_three (legendre (8*u+6) (not_exception (by omega) (by omega)))
  have hc := positive_residue6 hsum
  let y := a-1
  let z := b-c
  have hay : a = y+1 := by dsimp [y]; omega
  have hbz : b = z+c := by dsimp [z]; omega
  refine ⟨2*(a+1), 2*y, 2*z, 2*(b+c), ?_, by omega, ?_, ?_, 2, ?_⟩
  · rw [hay, hbz] at hsum ⊢
    linarith only [hsum]
  · dsimp [y, z]
    omega
  · dsimp [z]
    omega
  · norm_num
    omega

private theorem good_exception (legendre : ThreeSquaresSuffices) (j u : ℕ) :
    Good (2 * (4^j * (8*u+7))) := by
  induction j using Nat.strong_induction_on with
  | h j ih =>
    match j with
    | 0 => simpa using good_exception_even_base legendre u
    | 1 => simpa using good_exception_odd_base legendre u
    | k+2 =>
      convert good_sixteen_mul (ih k (by omega)) using 1
      rw [pow_add]
      ring

theorem good_even_of_three_squares (legendre : ThreeSquaresSuffices) (n : ℕ)
    (hn : Even n) : Good n := by
  obtain ⟨m, hm⟩ := hn
  rw [show n = 2*m by omega]
  by_cases h : ∃ j u : ℕ, m = 4^j * (8*u+7)
  · obtain ⟨j, u, rfl⟩ := h
    exact good_exception legendre j u
  · exact good_double (legendre m (fun j u hm => h ⟨j, u, hm⟩))

theorem good_even (n : ℕ) (hn : Even n) : Good n :=
  good_even_of_three_squares OMA1107R2H1Legendre.legendre_three_squares n hn

end A271775

#print axioms A271775.good_even_of_three_squares
#print axioms A271775.good_even

#print axioms OMA1107R2H1Legendre.legendre_three_squares
