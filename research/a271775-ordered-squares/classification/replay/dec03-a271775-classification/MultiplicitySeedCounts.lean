import Uniqueness

namespace A271775.Multiplicity

open OrderedFourSquares

private def uniqueTest {n : ℕ} (a : Rep n) (d y z : ℕ) : Bool :=
  let x := y+d^2
  let w := (n-(x^2+y^2+z^2)).sqrt
  !(x^2+y^2+z^2+w^2 == n && z ≤ y && z ≤ w) ||
    (d == a.d && y == a.y && z == a.z && w == a.w)

private theorem bounded_unique {n h k : ℕ} (a : Rep n)
    (hyz : n < h^2) (hd : n < k^4)
    (checked : ∀ d : Fin k, ∀ y z : Fin h, uniqueTest a d.val y.val z.val = true) :
    Nat.card (Rep n) = 1 := by
  apply Nat.card_eq_one_iff_unique.mpr
  refine ⟨⟨?_⟩,⟨a⟩⟩
  suffices all : ∀ b : Rep n, b = a from fun b c => (all b).trans (all c).symm
  intro b
  have hs := b.norm_eq
  have haux {x : ℕ} (hx : x^2 ≤ n) : x < h := by
    by_contra! hle
    have := Nat.pow_le_pow_left hle 2
    omega
  have hb : b.d < k := by
    by_contra! hle
    have hpower : b.d^4 = (b.d^2)^2 := by ring
    have hgap := b.gap_eq
    have hpow := Nat.pow_le_pow_left (show b.d^2 ≤ b.x by omega) 2
    have hbig := Nat.pow_le_pow_left hle 4
    omega
  have htest := checked ⟨b.d,hb⟩ ⟨b.y,haux (by omega)⟩ ⟨b.z,haux (by omega)⟩
  have hw : (n-(b.x^2+b.y^2+b.z^2)).sqrt = b.w := by
    rw [show n-(b.x^2+b.y^2+b.z^2) = b.w^2 by omega]
    simp
  have hgood : b.d = a.d ∧ b.y = a.y ∧ b.z = a.z ∧ b.w = a.w := by
    simpa [uniqueTest, b.gap_eq.symm, hw, hs, b.zy, b.zw, and_assoc] using htest
  apply Rep.ext
  · rw [b.gap_eq,a.gap_eq,hgood.1,hgood.2.1]
  · exact hgood.2.1
  · exact hgood.2.2.1
  · exact hgood.2.2.2
  · exact hgood.1

set_option maxHeartbeats 0
set_option maxRecDepth 32000

theorem count_three : Nat.card (Rep 3) = 1 := by
  apply bounded_unique (h := 2) (k := 2)
    (⟨1,1,0,1,0,by decide,by decide,by decide,by decide⟩ : Rep 3) (by decide) (by decide)
  decide +kernel

theorem count_eleven : Nat.card (Rep 11) = 1 := by
  apply bounded_unique (h := 4) (k := 2)
    (⟨1,1,0,3,0,by decide,by decide,by decide,by decide⟩ : Rep 11) (by decide) (by decide)
  decide +kernel

theorem count_forty_seven : Nat.card (Rep 47) = 1 := by
  apply bounded_unique (h := 7) (k := 3)
    (⟨3,3,2,5,0,by decide,by decide,by decide,by decide⟩ : Rep 47) (by decide) (by decide)
  decide +kernel

theorem count_eight : Nat.card (Rep 8) = 1 := by
  apply bounded_unique (h := 3) (k := 2)
    (⟨2,2,0,0,0,by decide,by decide,by decide,by decide⟩ : Rep 8) (by decide) (by decide)
  decide +kernel

theorem count_twenty_four : Nat.card (Rep 24) = 1 := by
  apply bounded_unique (h := 5) (k := 3)
    (⟨2,2,0,4,0,by decide,by decide,by decide,by decide⟩ : Rep 24) (by decide) (by decide)
  decide +kernel

theorem count_fifty_six : Nat.card (Rep 56) = 1 := by
  apply bounded_unique (h := 8) (k := 3)
    (⟨6,2,0,4,2,by decide,by decide,by decide,by decide⟩ : Rep 56) (by decide) (by decide)
  decide +kernel

theorem count_one_twenty : Nat.card (Rep 120) = 1 := by
  apply bounded_unique (h := 11) (k := 4)
    (⟨8,4,2,6,2,by decide,by decide,by decide,by decide⟩ : Rep 120) (by decide) (by decide)
  decide +kernel

theorem count_six_thirty_two : Nat.card (Rep 632) = 1 := by
  apply bounded_unique (h := 26) (k := 6)
    (⟨16,12,6,14,2,by decide,by decide,by decide,by decide⟩ : Rep 632) (by decide) (by decide)
  decide +kernel

#print axioms count_six_thirty_two

end A271775.Multiplicity
