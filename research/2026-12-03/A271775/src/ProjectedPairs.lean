import Bitset

namespace A271775MultiplicityBits

def squareParity (x : ℕ) : x^2 % 2 = x%2 := by
  rw [Nat.pow_mod]
  have h : x%2 = 0 ∨ x%2 = 1 := by omega
  rcases h with h | h <;> simp [h]

def complement (step r a : ℕ) : ℕ :=
  if a % step ≤ r then r-a%step else step+r-a%step

def carry (step r a : ℕ) : ℕ :=
  a/step + if a%step ≤ r then 0 else 1

theorem complement_lt {step r a : ℕ} (hr : r < step) : complement step r a < step := by
  have hm := Nat.mod_lt a (by omega : 0 < step)
  unfold complement
  split <;> omega

theorem complement_add {step r a : ℕ} (hr : r < step) :
    a + complement step r a = r+step*carry step r a := by
  have hm := Nat.mod_lt a (by omega : 0 < step)
  have he := Nat.mod_add_div a step
  unfold complement carry
  split <;> simp only [Nat.mul_add, Nat.mul_zero, Nat.mul_one] <;> omega

def SquareBucketSound (step r parity b : ℕ) : Prop :=
  ∀ i, b.testBit i = true → ∃ w, w%2 = parity ∧ w^2/2 = r+step*i

def buildBucket (step r : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, b => b
  | k+1, w, b =>
    if (w^2/2)%step = r then
      force (buildBucket step r k (w+2)) (b ||| ((1:ℕ) <<< ((w^2/2)/step)))
    else buildBucket step r k (w+2) b

theorem buildBucket_sound (step r parity k w b : ℕ) (hw : w%2 = parity)
    (hb : SquareBucketSound step r parity b) :
    SquareBucketSound step r parity (buildBucket step r k w b) := by
  induction k generalizing w b with
  | zero => exact hb
  | succ k ih =>
    rw [buildBucket]
    split
    · rename_i h
      rw [force_eq]
      apply ih _ _ (by omega)
      intro i hi
      rw [Nat.testBit_or, Bool.or_eq_true] at hi
      rcases hi with hi | hi
      · exact hb i hi
      · rw [Nat.testBit_shiftLeft, Bool.and_eq_true] at hi
        have hle : (w^2/2)/step ≤ i := of_decide_eq_true hi.1
        have he : i = (w^2/2)/step := by
          have hz := Nat.testBit_one_eq_true_iff_self_eq_zero.mp hi.2
          omega
        exact ⟨w,hw,by rw [he,←h,Nat.mod_add_div]⟩
    · exact ih _ _ (by omega) hb

def buckets (step r parity : ℕ) : ℕ := buildBucket step r 2829 parity 0

theorem buckets_sound (step r parity : ℕ) (hp : parity < 2) :
    SquareBucketSound step r parity (buckets step r parity) :=
  buildBucket_sound _ _ _ _ _ _ (Nat.mod_eq_of_lt hp) (by simp [SquareBucketSound])

def PairBucketSound (step r b : ℕ) : Prop :=
  ∀ i, b.testBit i = true → ∃ z w, z^2+w^2 = 2*(r+step*i)+1

def pairLine (step r maxBits : ℕ) (sq : ℕ → ℕ → ℕ) (z : ℕ) : ℕ :=
  let a := z^2/2
  ((sq (complement step r a) (1-z%2) <<< carry step r a) &&& maxBits)

theorem pairLine_sound {step r maxBits : ℕ} (hr : r < step) {sq : ℕ → ℕ → ℕ}
    (hs : ∀ a < step, ∀ p < 2, SquareBucketSound step a p (sq a p)) (z : ℕ) :
    PairBucketSound step r (pairLine step r maxBits sq z) := by
  intro i hi
  unfold pairLine at hi
  dsimp only at hi
  rw [Nat.testBit_and, Bool.and_eq_true, Nat.testBit_shiftLeft, Bool.and_eq_true] at hi
  obtain ⟨⟨hle, hbit⟩,_⟩ := hi
  have hp : carry step r (z^2/2) ≤ i := of_decide_eq_true hle
  obtain ⟨w,hw,hws⟩ := hs _ (complement_lt hr) _ (by omega) _ hbit
  have he : z^2/2 + w^2/2 = r+step*i := by
    have hc := complement_add (a := z^2/2) hr
    rw [hws, ← Nat.add_assoc, hc, Nat.add_assoc, ← Nat.mul_add,
      Nat.add_sub_of_le hp]
  exact ⟨z,w,by have hz := squareParity z; have hw' := squareParity w; omega⟩

def buildPairs (step r maxBits : ℕ) (sq : ℕ → ℕ → ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, b => b
  | k+1, z, b =>
    force (buildPairs step r maxBits sq k (z+1)) (b ||| pairLine step r maxBits sq z)

theorem buildPairs_sound {step r maxBits : ℕ} (hr : r < step) {sq : ℕ → ℕ → ℕ}
    (hs : ∀ a < step, ∀ p < 2, SquareBucketSound step a p (sq a p))
    (k z b : ℕ) (hb : PairBucketSound step r b) :
    PairBucketSound step r (buildPairs step r maxBits sq k z b) := by
  induction k generalizing z b with
  | zero => exact hb
  | succ k ih =>
    rw [buildPairs, force_eq]
    apply ih
    intro i hi
    rw [Nat.testBit_or, Bool.or_eq_true] at hi
    exact hi.elim (hb i) (pairLine_sound hr hs z i)

def buildPairTableRow (step r : ℕ) (sq : ℕ → ℕ → ℕ) : ℕ :=
  force (fun cap => buildPairs step r cap sq 4001 0 0) (lowMask (16000000/step+1))

theorem buildPairTableRow_sound {step r : ℕ} (hr : r < step) {sq : ℕ → ℕ → ℕ}
    (hs : ∀ a < step, ∀ p < 2, SquareBucketSound step a p (sq a p)) :
    PairBucketSound step r (buildPairTableRow step r sq) := by
  rw [buildPairTableRow,force_eq]
  exact buildPairs_sound hr hs _ _ _ (by simp [PairBucketSound])

end A271775MultiplicityBits
