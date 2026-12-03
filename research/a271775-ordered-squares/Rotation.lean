import OddTriangles

namespace A271775

/-- Absolute difference in natural numbers. -/
def dist (a b : ℕ) : ℕ := a - b + (b - a)

/-- The rotated triple has margin at least its original second coordinate. -/
theorem rotation_margin {a b c : ℕ} (ha : a ≤ 2*b) (hc : c ≤ b) :
    b + dist (dist (3*b) (4*a)) (5*c) ≤ 3*a + 4*b := by
  unfold dist
  omega

/-- For the diagonal scaling, twice the margin is at least `5*a`. -/
theorem scaling_margin {a b c : ℕ} (ha : 2*b ≤ a) (hc : c ≤ b) :
    5*a + 2*dist (5*b) (5*c) ≤ 2*(5*a) := by
  unfold dist
  omega

private theorem rotation_sq (a b c : ℕ) :
    (3*a+4*b)^2 + (dist (3*b) (4*a))^2 + (5*c)^2 =
      25*(a^2+b^2+c^2) := by
  by_cases h : 4*a ≤ 3*b
  · have he : dist (3*b) (4*a) + 4*a = 3*b := by unfold dist; omega
    zify at he ⊢
    have hs := congrArg (fun t : ℤ => t^2)
      (show (dist (3*b) (4*a) : ℤ) = 3*(b : ℤ)-4*(a : ℤ) by linarith)
    nlinarith only [hs]
  · have he : dist (3*b) (4*a) + 3*b = 4*a := by unfold dist; omega
    zify at he ⊢
    have hs := congrArg (fun t : ℤ => t^2)
      (show (dist (3*b) (4*a) : ℤ) = 4*(a : ℤ)-3*(b : ℤ) by linarith)
    nlinarith only [hs]

/-- There is a parity-preserving triple of squared norm `25*L` whose margin
dominates a natural number `t` with `L ≤ 6*t^2`. -/
theorem balanced_triple {L a b c : ℕ} (hs : a^2+b^2+c^2 = L) (hc : c ≤ b) :
    ∃ a' b' c' t : ℕ, a'^2+b'^2+c'^2 = 25*L ∧
      a' % 2 = a % 2 ∧ b' % 2 = b % 2 ∧ c' % 2 = c % 2 ∧
      t + dist b' c' ≤ a' ∧ L ≤ 6*t^2 := by
  by_cases ha : 2*b ≤ a
  · refine ⟨5*a, 5*b, 5*c, a, by linarith only [hs], by omega, by omega, by omega, ?_, ?_⟩
    · have hm := scaling_margin ha hc
      omega
    · have hb2 := Nat.pow_le_pow_left (show b ≤ a by omega) 2
      have hc2 := Nat.pow_le_pow_left (show c ≤ a by omega) 2
      omega
  · refine ⟨3*a+4*b, dist (3*b) (4*a), 5*c, b, ?_, by omega, ?_, by omega,
      rotation_margin (by omega) hc, ?_⟩
    · rw [rotation_sq, hs]
    · unfold dist
      omega
    · have ha2 := Nat.pow_le_pow_left (show a ≤ 2*b by omega) 2
      have hc2 := Nat.pow_le_pow_left hc 2
      nlinarith only [hs, ha2, hc2]

private theorem goodWithGap_of_margin {n a b c g : ℕ}
    (hs : a^2+b^2+c^2+g^2 = 2*n)
    (ha : a % 2 = g % 2) (hbc : b % 2 = c % 2)
    (hm : g + dist b c ≤ a) : GoodWithGap n g := by
  wlog hcb : c ≤ b generalizing b c
  · exact this (by linarith only [hs]) hbc.symm (by simpa [dist, add_comm] using hm) (by omega)
  let x := (a+g)/2
  let y := (a-g)/2
  let z := (b-c)/2
  let w := (b+c)/2
  have hm' : g + (b-c) ≤ a := by unfold dist at hm; omega
  have hxy : x = y+g := by dsimp [x, y]; omega
  have hsa : a = x+y := by dsimp [x, y]; omega
  have hsb : b = w+z := by dsimp [w, z]; omega
  have hsc : w = c+z := by dsimp [w, z]; omega
  have hzy : z ≤ y := by dsimp [z, y]; omega
  have hzw : z ≤ w := by dsimp [z, w]; omega
  refine ⟨x, y, z, w, ?_, by omega, hzy, hzw, by omega⟩
  rw [hsa, hsb, hsc, hxy] at hs
  rw [hxy, hsc]
  linarith only [hs]

private theorem fourth_mod_eight (a : ℕ) : a^4 % 8 = a % 2 := by
  have h : a % 8 < 8 := Nat.mod_lt _ (by decide)
  have he : a % 2 = a % 8 % 2 := by omega
  rw [Nat.pow_mod a 4 8, he]
  generalize a % 8 = r at *
  interval_cases r <;> decide

private theorem sq_mod_four (a : ℕ) : a^2 % 4 = a % 2 := by
  have h : a % 4 < 4 := Nat.mod_lt _ (by decide)
  have he : a % 2 = a % 4 % 2 := by omega
  rw [Nat.pow_mod a 2 4, he]
  generalize a % 4 = r at *
  interval_cases r <;> decide

private theorem admissible {L : ℕ} (h4 : L % 4 ≠ 0) (h8 : L % 8 ≠ 7) :
    ∀ j u : ℕ, L ≠ 4^j*(8*u+7) := by
  intro j u heq
  cases j with
  | zero =>
    simp at heq
    omega
  | succ j =>
    rw [pow_succ, mul_assoc, mul_comm 4, ← mul_assoc, mul_comm _ 4] at heq
    omega

private theorem parity_order {L d : ℕ} (hL : (L%4+d%2)%4 = 2)
    (h : ∃ a b c : ℕ, a^2+b^2+c^2 = L) :
    ∃ a b c : ℕ, a^2+b^2+c^2 = L ∧ a%2 = d%2 ∧ b%2 = c%2 ∧ c ≤ b := by
  obtain ⟨a, b, c, hs⟩ := h
  have hm : (a^2%4+b^2%4+c^2%4+d%2)%4 = 2 := by omega
  simp only [sq_mod_four] at hm
  have hp : (a%2 = d%2 ∧ b%2 = c%2) ∨ (b%2 = d%2 ∧ a%2 = c%2) ∨
      (c%2 = d%2 ∧ a%2 = b%2) := by omega
  rcases hp with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rcases le_total c b with hcb | hbc
    · exact ⟨a, b, c, hs, h1, h2, hcb⟩
    · exact ⟨a, c, b, by linarith only [hs], h1, h2.symm, hbc⟩
  · rcases le_total c a with hca | hac
    · exact ⟨b, a, c, by linarith only [hs], h1, h2, hca⟩
    · exact ⟨b, c, a, by linarith only [hs], h1, h2.symm, hac⟩
  · rcases le_total b a with hba | hab
    · exact ⟨c, a, b, by linarith only [hs], h1, h2, hba⟩
    · exact ⟨c, b, a, by linarith only [hs], h1, h2.symm, hab⟩

/-- For odd `n` the quotient by 25 has one of the four admissible residues. -/
theorem scaled_residual_mod_eight {n d L : ℕ} (hn : Odd n)
    (hs : 25*L + d^4 = 2*n) : L%8 = 1 ∨ L%8 = 2 ∨ L%8 = 5 ∨ L%8 = 6 := by
  obtain ⟨k, hk⟩ := hn
  have he : (2*n)%8 = (L%8 + d%2)%8 := by
    rw [← hs, Nat.add_mod, fourth_mod_eight, Nat.mul_mod]
    norm_num
  have hn8 : (2*n)%8 = 2 ∨ (2*n)%8 = 6 := by omega
  omega

/-- Construct the prescribed square gap for a divisible residual of sufficient size. -/
theorem goodWithGap_of_scaled_residual {n d L : ℕ} (hn : Odd n)
    (hs : 25*L + d^4 = 2*n) (hsize : 6*d^4 ≤ L) : GoodWithGap n (d^2) := by
  have h8cases := scaled_residual_mod_eight hn hs
  obtain ⟨k, hk⟩ := hn
  have hmod : (L%4+d%2)%4 = 2 := by
    have hd := fourth_mod_eight d
    omega
  have h4 : L%4 ≠ 0 := by omega
  have h8 : L%8 ≠ 7 := by omega
  obtain ⟨a, b, c, habc, ha, hp, hc⟩ := parity_order hmod
    (OMA1107R2H1Legendre.legendre_three_squares L (admissible h4 h8))
  obtain ⟨a', b', c', t, hsum, ha', hb', hc', hm, ht⟩ := balanced_triple habc hc
  have ht' : d^2 ≤ t := by
    by_contra! h
    have hsq := Nat.pow_lt_pow_left h (show 2 ≠ 0 by decide)
    rw [← pow_mul] at hsq
    change t^2 < d^4 at hsq
    omega
  have hd : d^2 % 2 = d % 2 := by
    have haux := sq_mod_four d
    omega
  apply goodWithGap_of_margin (a := a') (b := b') (c := c')
  · rw [← pow_mul]
    change a'^2+b'^2+c'^2+d^4 = 2*n
    omega
  · omega
  · omega
  · omega

/-- Odd multiples of 25 admit equal first and second coordinates. -/
theorem goodWithGap_odd_multiple_25 {n : ℕ} (hn : Odd n) (h25 : n % 25 = 0) :
    GoodWithGap n 0 := by
  simpa using goodWithGap_of_scaled_residual (d := 0) (L := 2*(n/25)) hn (by omega) (by simp)

theorem good_odd_multiple_25 {n : ℕ} (hn : Odd n) (h25 : n % 25 = 0) : Good n :=
  (goodWithGap_odd_multiple_25 hn h25).good ⟨0, by simp⟩

/-- The gap parameter selected by the residue modulo 25. -/
def residueGap (n : ℕ) : ℕ :=
  match n%25 with
  | 3 => 3
  | 8 => 2
  | 13 => 1
  | 18 => 9
  | 23 => 6
  | _ => 0

/-- For the selected residues, the nonnegative residual is a multiple of 25. -/
theorem residue_quotient {n : ℕ} (h5 : n % 5 = 3)
    (hsize : (residueGap n)^4 ≤ 2*n) :
    25*((2*n-(residueGap n)^4)/25) + (residueGap n)^4 = 2*n := by
  have hcases : n%25 = 3 ∨ n%25 = 8 ∨ n%25 = 13 ∨ n%25 = 18 ∨ n%25 = 23 := by omega
  rcases hcases with h | h | h | h | h <;> simp [residueGap, h] at hsize ⊢ <;> omega

/-- For the five selected residues the construction works as soon as the
residual is at least `150*d^4`. -/
theorem goodWithGap_odd_mod5_three {n : ℕ} (hn : Odd n) (h5 : n % 5 = 3)
    (hsize : 151*(residueGap n)^4 ≤ 2*n) : GoodWithGap n ((residueGap n)^2) := by
  have hdiv := residue_quotient h5 (by omega : (residueGap n)^4 ≤ 2*n)
  exact goodWithGap_of_scaled_residual hn hdiv (by omega)

theorem good_odd_mod5_three_large {n : ℕ} (hn : Odd n) (h5 : n % 5 = 3)
    (hlarge : 500000 ≤ n) : Good n := by
  have hcases : n%25 = 3 ∨ n%25 = 8 ∨ n%25 = 13 ∨ n%25 = 18 ∨ n%25 = 23 := by omega
  have hs : 151*(residueGap n)^4 ≤ 2*n := by
    rcases hcases with h | h | h | h | h <;> simp [residueGap, h] <;> omega
  exact (goodWithGap_odd_mod5_three hn h5 hs).good ⟨residueGap n, by ring⟩

end A271775

#print axioms A271775.rotation_margin
#print axioms A271775.scaling_margin
#print axioms A271775.scaled_residual_mod_eight
#print axioms A271775.balanced_triple
#print axioms A271775.goodWithGap_of_scaled_residual
#print axioms A271775.goodWithGap_odd_multiple_25
#print axioms A271775.good_odd_multiple_25
#print axioms A271775.residue_quotient
#print axioms A271775.goodWithGap_odd_mod5_three
#print axioms A271775.good_odd_mod5_three_large



