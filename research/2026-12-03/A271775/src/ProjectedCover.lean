import ProjectedPairs
import DoubleBitset

namespace A271775MultiplicityBits

def alignAt (lo width offset b : ℕ) : ℕ :=
  (if lo ≤ offset then b <<< (offset-lo) else b >>> (lo-offset)) &&& lowMask width

theorem alignAt_sound {lo width offset b i : ℕ}
    (h : (alignAt lo width offset b).testBit i = true) :
    i < width ∧ ∃ j, offset+j = lo+i ∧ b.testBit j = true := by
  unfold alignAt at h
  rw [Nat.testBit_and, Bool.and_eq_true] at h
  refine ⟨?_,?_⟩
  · have hb := h.2
    rw [lowMask,Nat.testBit_two_pow_sub_one] at hb
    exact of_decide_eq_true hb
  · by_cases he : lo ≤ offset
    · have hleft := h.1
      rw [if_pos he,Nat.testBit_shiftLeft,Bool.and_eq_true] at hleft
      have hh := of_decide_eq_true hleft.1
      exact ⟨_,by omega,hleft.2⟩
    · have hright := h.1
      rw [if_neg he,Nat.testBit_shiftRight] at hright
      exact ⟨_,by omega,hright⟩

def row (step r : ℕ) (table : ℕ → ℕ) (lo width y : ℕ) : ℕ :=
  if r ≤ 2*y^2 then
    alignAt lo (min width ((2*y^2-r)/step+1-lo))
      (carry step r (y^2)) (table (complement step r (y^2)))
  else 0

theorem row_sound_projected {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (hs : ∀ a < step, PairBucketSound step a (table a)) {lo width y i : ℕ}
    (h : (row step r table lo width y).testBit i = true) :
    GapZero (2*(r+step*(lo+i))+1) y := by
  unfold row at h
  split at h
  · rename_i hsmall
    obtain ⟨hwidth,j,hj,hbits⟩ := alignAt_sound h
    obtain ⟨z,w,hn⟩ := hs _ (complement_lt hr) j hbits
    have hc := complement_add (a := y^2) hr
    have hsum : y^2 + (complement step r (y^2) + step*j) = r+step*(lo+i) := by
      rw [← Nat.add_assoc,hc,Nat.add_assoc,← Nat.mul_add,hj]
    have hdiv : lo+i ≤ (2*y^2-r)/step := by
      have hh := Nat.lt_of_lt_of_le hwidth (Nat.min_le_right ..)
      omega
    have hmul := Nat.mul_le_mul_left step hdiv
    have hmod := Nat.mod_add_div (2*y^2-r) step
    have hi : r+step*(lo+i) ≤ 2*y^2 := by omega
    have hzy : z ≤ y ∨ w ≤ y := by
      by_contra! hne
      obtain ⟨hz,hw⟩ := hne
      have hz' := Nat.pow_le_pow_left (show y+1 ≤ z by omega) 2
      have hw' := Nat.pow_le_pow_left (show y+1 ≤ w by omega) 2
      have hy : (y+1)^2 = y^2+2*y+1 := by
        simp only [pow_two,Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
        omega
      omega
    rcases hzy with hz | hw
    · exact gap_zero' (w := w) hz (by omega)
    · exact gap_zero' (w := z) hw (by omega)
  · simp at h

def FirstStrideSound (step r lo y b : ℕ) : Prop :=
  ∀ i, b.testBit i = true → ∃ t < y, GapZero (2*(r+step*(lo+i))+1) t

def DoubleStrideSound (step r lo b : ℕ) : Prop :=
  ∀ i, b.testBit i = true → Double (2*(r+step*(lo+i))+1)

def saturateStride (step r : ℕ) (table : ℕ → ℕ) (lo width mask : ℕ) :
    ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, second => second
  | k+1, y, first, second =>
    if second = mask then second else
      force (fun v =>
        force (fun f =>
          force (saturateStride step r table lo width mask k (y+1) f)
            (second ||| (first &&& v))) (first ||| v))
        (row step r table lo width y)

theorem saturateStride_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (h : ∀ a < step, PairBucketSound step a (table a)) (lo width mask k y f s : ℕ)
    (hf : FirstStrideSound step r lo y f) (hs : DoubleStrideSound step r lo s) :
    DoubleStrideSound step r lo (saturateStride step r table lo width mask k y f s) := by
  induction k generalizing y f s with
  | zero => exact hs
  | succ k ih =>
    rw [saturateStride]
    split
    · exact hs
    simp only [force_eq]
    apply ih
    · intro i hi
      rw [Nat.testBit_or, Bool.or_eq_true] at hi
      rcases hi with hfirst | hrow
      · obtain ⟨t,ht,ht'⟩ := hf i hfirst
        exact ⟨t,by omega,ht'⟩
      · exact ⟨y,Nat.lt_succ_self y,row_sound_projected hr h hrow⟩
    · intro i hi
      rw [Nat.testBit_or, Bool.or_eq_true] at hi
      rcases hi with hsecond | hrow
      · exact hs i hsecond
      · rw [Nat.testBit_and, Bool.and_eq_true] at hrow
        obtain ⟨t,ht,ht'⟩ := hf i hrow.1
        exact ⟨t,y,ht,ht',row_sound_projected hr h hrow.2⟩

def strideBand (step r : ℕ) (table : ℕ → ℕ) (lo width : ℕ) : ℕ :=
  let first := sqrtBound (r+step*lo-16000000)
  let last := sqrtBound (r+step*(lo+width)-1)
  force (fun mask => saturateStride step r table lo width mask (last+1-first) first 0 0)
    (lowMask width)

theorem strideBand_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (h : ∀ a < step, PairBucketSound step a (table a)) (lo width : ℕ) :
    DoubleStrideSound step r lo (strideBand step r table lo width) := by
  simp only [strideBand,force_eq]
  exact saturateStride_sound hr h _ _ _ _ _ _ _ (by simp [FirstStrideSound])
    (by simp [DoubleStrideSound])

end A271775MultiplicityBits
