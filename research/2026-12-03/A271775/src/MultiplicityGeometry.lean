import Bridge

namespace A271775.Multiplicity

/-- The free rotation of denominator 9 with the stronger squared margin
    used in the classification. -/
def ScaleNine : Prop :=
  ∀ a b c : ℕ, c ≤ b →
    ∃ A B C : ℕ, A^2+B^2+C^2 = 81*(a^2+b^2+c^2) ∧
      PreservesParity a b c A B C ∧
      81*(a^2+b^2+c^2) ≤ 9*(A-dist B C)^2

def sevenTest (M : ℕ) : Prop :=
  M%7 = 0 ∨ M%7 = 3 ∨ M%7 = 5 ∨ M%7 = 6

instance (M : ℕ) : Decidable (sevenTest M) := by
  unfold sevenTest
  infer_instance

/-- The denominator-7 rotation allows permutation of the coordinates. -/
def RotateSeven : Prop :=
  ∀ M : ℕ, sevenTest M → (∃ a b c : ℕ, a^2+b^2+c^2 = M) →
    ∃ A B C : ℕ, A^2+B^2+C^2 = M ∧ M ≤ 25*(A-dist B C)^2

private theorem initialOdd {m g k N : ℕ} (hm : Odd m) (hk : k%4 = 1)
    (hN : k*N + g^2 = 2*m) :
    ∃ a b c : ℕ, a^2+b^2+c^2 = N ∧ a%2 = g%2 ∧ b%2 = c%2 ∧ c ≤ b := by
  have h := congrArg (· % 4) hN
  rw [Nat.add_mod, Nat.mul_mod k N, hk, one_mul, Nat.mod_mod, sq_mod_four] at h
  obtain ⟨t, ht⟩ := hm
  have hpar : (N%4+g%2)%4 = 2 := by omega
  exact parity_order hpar
    (OMA1107R2H1Legendre.legendre_three_squares N (admissible (by omega) (by omega)))

private theorem norm_le_height {a b c : ℕ} (hc : c ≤ b) :
    a^2+b^2+c^2 ≤ 3*(max a b)^2 := by
  have ha := Nat.pow_le_pow_left (le_max_left a b) 2
  have hb := Nat.pow_le_pow_left (le_max_right a b) 2
  have hcc := Nat.pow_le_pow_left (hc.trans (le_max_right a b)) 2
  omega

private theorem gap_of_squared_margin {m g L A B C K : ℕ}
    (hL : L+g^2 = 2*m) (hnorm : A^2+B^2+C^2 = L) (hpos : 0 < L)
    (ha : A%2 = g%2) (hbc : B%2 = C%2)
    (hK : 0 < K) (hsize : K*g^2 ≤ L) (hbound : L ≤ K*(A-dist B C)^2) :
    GoodWithGap m g := by
  have hdist : dist B C ≤ A := by
    by_contra! hd
    have hz : A-dist B C = 0 := by omega
    simp [hz] at hbound
    omega
  have hgap : g ≤ A-dist B C := by
    by_contra! h
    have hlt := Nat.mul_lt_mul_of_pos_left
      (Nat.pow_lt_pow_left h (show 2 ≠ 0 by decide)) hK
    exact (not_lt_of_ge (hsize.trans hbound)) hlt
  apply goodWithGap_of_margin (a := A) (b := B) (c := C)
  · omega
  · exact ha
  · exact hbc
  · omega

theorem oddGap231 (geom : ModularGeometry) {m g : ℕ} (hm : Odd m)
    (hsize : 76*g^2 ≤ 2*m) (hM : ModularTest (2*m-g^2)) :
    GoodWithGap m g := by
  let M := 2*m-g^2
  have hL : M+g^2 = 2*m := by dsimp [M]; omega
  obtain ⟨a,b,c,hN,ha,hbc,hc⟩ := initialOdd hm (k := 1) (by decide)
    (by simpa only [one_mul] using hL)
  obtain ⟨A,B,C,heq,⟨hpA,hpB,hpC⟩,hmargin⟩ := geom a b c hc (by simpa [hN] using hM)
  have hbound : M ≤ 75*(A-dist B C)^2 := by
    calc
      M = a^2+b^2+c^2 := hN.symm
      _ ≤ 3*(max a b)^2 := norm_le_height hc
      _ ≤ 3*(5*(A-dist B C))^2 := Nat.mul_le_mul_left 3 (Nat.pow_le_pow_left hmargin 2)
      _ = _ := by ring
  exact gap_of_squared_margin hL (heq.trans hN) (by have := hm.pos; omega)
    (hpA.trans ha) (hpB.trans (hbc.trans hpC.symm)) (by decide) (by omega) hbound

theorem oddGap81 (geom : ScaleNine) {m g : ℕ} (hm : Odd m)
    (hsize : 10*g^2 ≤ 2*m) (hM : 81 ∣ 2*m-g^2) :
    GoodWithGap m g := by
  obtain ⟨N,hN⟩ := hM
  have hL : 81*N+g^2 = 2*m := by omega
  obtain ⟨a,b,c,heq,ha,hbc,hc⟩ := initialOdd hm (by decide : 81%4 = 1) hL
  obtain ⟨A,B,C,hscaled,⟨hpA,hpB,hpC⟩,hbound⟩ := geom a b c hc
  rw [heq] at hscaled hbound
  exact gap_of_squared_margin hL hscaled (by have := hm.pos; omega)
    (hpA.trans ha) (hpB.trans (hbc.trans hpC.symm)) (by decide) (by omega) hbound

private theorem odd_coordinates {A B C N : ℕ} (heq : A^2+B^2+C^2 = N)
    (hN : N%8 = 3) : A%2 = 1 ∧ B%2 = 1 ∧ C%2 = 1 := by
  have h := congrArg (· % 4) heq
  have h' : (A^2%4+B^2%4+C^2%4)%4 = N%4 := by omega
  simp only [sq_mod_four] at h'
  omega

theorem evenGapSevenOdd (geom : RotateSeven) {u d : ℕ} (hu : Odd u) (hd : d%2 = 1)
    (hsize : 26*d^4 ≤ 4*u) (hM : sevenTest (4*u-d^4)) :
    GoodWithGap (2*u) (d^2) := by
  let M := 4*u-d^4
  have hsum : M+d^4 = 4*u := by dsimp [M]; omega
  have hd8 := fourth_mod_eight d
  have hd4 := sq_mod_four d
  have hdpow : (d^2)^2 = d^4 := by ring
  have h8 : M%8 = 3 := by obtain ⟨t,ht⟩ := hu; omega
  obtain ⟨A,B,C,heq,hbound⟩ := geom M hM
    (OMA1107R2H1Legendre.legendre_three_squares M (admissible (by omega) (by omega)))
  obtain ⟨ha,hb,hc⟩ := odd_coordinates heq h8
  apply gap_of_squared_margin (m := 2*u) (g := d^2) (K := 25) (L := M)
  · rw [hdpow]; omega
  · exact heq
  · omega
  · omega
  · omega
  · decide
  · rw [hdpow]; omega
  · exact hbound

def admissibleEight (M : ℕ) : Prop :=
  M%8 = 1 ∨ M%8 = 2 ∨ M%8 = 3 ∨ M%8 = 5 ∨ M%8 = 6

instance (M : ℕ) : Decidable (admissibleEight M) := by
  unfold admissibleEight
  infer_instance

theorem evenGapSevenDouble (geom : RotateSeven) {u d : ℕ}
    (hu : Odd u) (hsize : 26*d^4 ≤ u) (hM : sevenTest (u-d^4))
    (hgood : admissibleEight (u-d^4)) : GoodWithGap (2*u) (2*d^2) := by
  let M := u-d^4
  have hsum : M+d^4 = u := by dsimp [M]; omega
  have h4 : M%4 ≠ 0 := by unfold admissibleEight at hgood; omega
  have h8 : M%8 ≠ 7 := by unfold admissibleEight at hgood; omega
  obtain ⟨A,B,C,heq,hbound⟩ := geom M hM
    (OMA1107R2H1Legendre.legendre_three_squares M (admissible h4 h8))
  have hdist : dist (2*B) (2*C) = 2*dist B C := by unfold dist; omega
  apply gap_of_squared_margin (m := 2*u) (g := 2*d^2) (K := 25) (L := 4*M)
    (A := 2*A) (B := 2*B) (C := 2*C)
  · calc
      4*M + (2*d^2)^2 = 4*(M+d^4) := by ring
      _ = 2*(2*u) := by omega
  · calc
      (2*A)^2+(2*B)^2+(2*C)^2 = 4*(A^2+B^2+C^2) := by ring
      _ = 4*M := by rw [heq]
  · have := hu.pos; omega
  · omega
  · omega
  · decide
  · calc
      25*(2*d^2)^2 = 100*d^4 := by ring
      _ ≤ 4*M := by omega
  · have ht : 2*A-dist (2*B) (2*C) = 2*(A-dist B C) := by rw [hdist]; omega
    rw [ht]
    calc
      4*M ≤ 4*(25*(A-dist B C)^2) := Nat.mul_le_mul_left 4 hbound
      _ = 25*(2*(A-dist B C))^2 := by ring

#print axioms oddGap231
#print axioms oddGap81
#print axioms evenGapSevenOdd
#print axioms evenGapSevenDouble

end A271775.Multiplicity
