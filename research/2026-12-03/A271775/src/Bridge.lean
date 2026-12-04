import Rotation

namespace A271775

def SplitAt (p M : ℕ) : Prop :=
  ∃ r : Fin p, 0 < r.val ∧ (r.val^2 + M) % p = 0

theorem splitAt_iff {p M : ℕ} :
    SplitAt p M ↔ ∃ r : ℕ, 0 < r ∧ r < p ∧ (r^2 + M) % p = 0 := by
  constructor
  · rintro ⟨r, hr, hz⟩
    exact ⟨r.val, hr, r.isLt, hz⟩
  · rintro ⟨r, hr, hp, hz⟩
    exact ⟨⟨r, hp⟩, hr, hz⟩

def ModularTest (M : ℕ) : Prop :=
  SplitAt 3 M ∧ SplitAt 7 M ∧ SplitAt 11 M

instance (p M : ℕ) : Decidable (SplitAt p M) :=
  inferInstanceAs (Decidable (∃ r : Fin p, 0 < r.val ∧ (r.val^2 + M) % p = 0))

instance (M : ℕ) : Decidable (ModularTest M) :=
  inferInstanceAs (Decidable (SplitAt 3 M ∧ SplitAt 7 M ∧ SplitAt 11 M))

def PreservesParity (a b c A B C : ℕ) : Prop :=
  A % 2 = a % 2 ∧ B % 2 = b % 2 ∧ C % 2 = c % 2

def ModularGeometry : Prop :=
  ∀ a b c : ℕ, c ≤ b → ModularTest (a^2 + b^2 + c^2) →
    ∃ A B C : ℕ, A^2 + B^2 + C^2 = a^2 + b^2 + c^2 ∧
      PreservesParity a b c A B C ∧ max a b ≤ 5 * (A - dist B C)

def ScaledGeometry : Prop :=
  ∀ a b c : ℕ, c ≤ b →
    ∃ A B C : ℕ, A^2 + B^2 + C^2 = 81 * (a^2 + b^2 + c^2) ∧
      PreservesParity a b c A B C ∧ 9 * max a b ≤ 5 * (A - dist B C)

private theorem initialTriple {n d k L : ℕ} (hn : Odd n)
    (hk : k % 8 = 1) (hs : k * L + d^4 = 2*n) :
    ∃ a b c : ℕ, a^2 + b^2 + c^2 = L ∧ a%2 = d%2 ∧ b%2 = c%2 ∧ c ≤ b := by
  have hr : (2*n)%8 = (L%8 + d%2)%8 := by
    rw [← hs, Nat.add_mod, Nat.mul_mod, hk, fourth_mod_eight]
    simp
  obtain ⟨t, ht⟩ := hn
  have hodd : (2*n)%8 = 2 ∨ (2*n)%8 = 6 := by omega
  have hparity : (L%4+d%2)%4 = 2 := by omega
  have h4 : L%4 ≠ 0 := by omega
  have h8 : L%8 ≠ 7 := by omega
  exact parity_order hparity
    (OMA1107R2H1Legendre.legendre_three_squares L (admissible h4 h8))

private theorem norm_le_max {a b c : ℕ} (hc : c ≤ b) :
    a^2 + b^2 + c^2 ≤ 3 * (max a b)^2 := by
  have ha := Nat.pow_le_pow_left (le_max_left a b) 2
  have hb := Nat.pow_le_pow_left (le_max_right a b) 2
  have hcc := Nat.pow_le_pow_left (hc.trans (le_max_right a b)) 2
  omega

private theorem goodWithGap_of_geometry {n d k a b c A B C : ℕ}
    (hn : Odd n) (hsize : 38*d^4 ≤ n) (hc : c ≤ b)
    (hs : k^2 * (a^2+b^2+c^2) + d^4 = 2*n)
    (hs' : A^2+B^2+C^2 = k^2 * (a^2+b^2+c^2))
    (ha : a%2 = d%2) (hb : b%2 = c%2)
    (hp : PreservesParity a b c A B C) (hm : k * max a b ≤ 5 * (A-dist B C)) :
    GoodWithGap n (d^2) := by
  have hnorm := Nat.mul_le_mul_left (k^2) (norm_le_max (a := a) hc)
  have hscaled : k^2*(a^2+b^2+c^2) ≤ 3*(k*max a b)^2 :=
    hnorm.trans_eq (by ring)
  have hmass : 75*d^4 ≤ k^2*(a^2+b^2+c^2) := by omega
  have hmpos : 0 < k*max a b := by
    by_contra! h
    have hz : k*max a b = 0 := by omega
    rw [hz] at hscaled
    have : 0 < n := hn.pos
    change k^2*(a^2+b^2+c^2) ≤ 0 at hscaled
    omega
  have hdist : dist B C ≤ A := by omega
  have hsquare : k^2*(a^2+b^2+c^2) ≤ 75*(A-dist B C)^2 := by
    calc
      _ ≤ 3*(k*max a b)^2 := hscaled
      _ ≤ 3*(5*(A-dist B C))^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hm 2)
      _ = _ := by ring
  have hgap : d^2 ≤ A-dist B C := by
    by_contra! he
    have ht := Nat.pow_lt_pow_left he (by decide : 2 ≠ 0)
    rw [← pow_mul] at ht
    change (A-dist B C)^2 < d^4 at ht
    omega
  obtain ⟨hpA, hpB, hpC⟩ := hp
  have hd := sq_mod_four d
  apply goodWithGap_of_margin (a := A) (b := B) (c := C)
  · rw [← pow_mul, hs']
    exact hs
  · omega
  · omega
  · omega

theorem goodWithGap_of_modular_residual (geom : ModularGeometry) {n d : ℕ}
    (hn : Odd n) (hsize : 38*d^4 ≤ n) (hM : ModularTest (2*n-d^4)) :
    GoodWithGap n (d^2) := by
  let M := 2*n-d^4
  have hs : M + d^4 = 2*n := by dsimp [M]; omega
  obtain ⟨a,b,c,hL,ha,hb,hc⟩ := initialTriple hn (k := 1) (by decide)
    (by simpa only [one_mul] using hs)
  obtain ⟨A,B,C,hs',hp,hm⟩ := geom a b c hc (by simpa only [hL] using hM)
  exact goodWithGap_of_geometry (k := 1) hn hsize hc
    (by simpa only [one_pow, one_mul, hL] using hs)
    (by simpa only [one_pow, one_mul] using hs') ha hb hp (by simpa only [one_mul] using hm)

theorem goodWithGap_of_residual_dvd_81 (geom : ScaledGeometry) {n d : ℕ}
    (hn : Odd n) (hsize : 38*d^4 ≤ n) (hM : 81 ∣ 2*n-d^4) :
    GoodWithGap n (d^2) := by
  obtain ⟨L,hL⟩ := hM
  have hs : 81*L + d^4 = 2*n := by omega
  obtain ⟨a,b,c,hL',ha,hb,hc⟩ := initialTriple hn (by decide : 81 % 8 = 1) hs
  obtain ⟨A,B,C,hs',hp,hm⟩ := geom a b c hc
  exact goodWithGap_of_geometry (k := 9) hn hsize hc
    (by simpa only [hL', show (9 : ℕ)^2 = 81 by decide] using hs) hs' ha hb hp hm

theorem good_odd_of_residual (modular : ModularGeometry) (scaled : ScaledGeometry)
    {n d : ℕ} (hn : Odd n) (hsize : 38*d^4 ≤ n)
    (hM : ModularTest (2*n-d^4) ∨ 81 ∣ 2*n-d^4) : Good n := by
  have hg : GoodWithGap n (d^2) := hM.elim
    (goodWithGap_of_modular_residual modular hn hsize)
    (goodWithGap_of_residual_dvd_81 scaled hn hsize)
  exact hg.good ⟨d, by ring⟩

#print axioms good_odd_of_residual

end A271775
