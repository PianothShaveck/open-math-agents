import Coverage

namespace A271775MultiplicityBits

def searchRadius (hi : ℕ) : ℕ :=
  if hi ≤ 80000000 then 2000000
  else if hi ≤ 280000000 then 4000000
  else if hi ≤ 820000000 then 8000000
  else 16000000

def tightBand (step r : ℕ) (table : ℕ → ℕ) (lo width : ℕ) : ℕ :=
  let globalLo := r+step*lo
  let globalHi := r+step*(lo+width)
  let first := max (sqrtBound (globalLo-searchRadius globalHi)) (sqrtBound (globalLo/2))
  let last := sqrtBound (globalHi-1)
  force (fun mask => saturateStride step r table lo width mask (last+1-first) first 0 0)
    (lowMask width)

theorem tightBand_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (h : ∀ a < step, PairBucketSound step a (table a)) (lo width : ℕ) :
    DoubleStrideSound step r lo (tightBand step r table lo width) := by
  simp only [tightBand,force_eq]
  exact saturateStride_sound hr h _ _ _ _ _ _ _ (by simp [FirstStrideSound])
    (by simp [DoubleStrideSound])

def tightCovers (step r : ℕ) (table : ℕ → ℕ) (vs : List ℕ) (lo width : ℕ) : Bool :=
  decide (tightBand step r table lo width ||| maskOf lo width vs = lowMask width)

theorem tightCovers_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (ht : ∀ a < step, PairBucketSound step a (table a)) {vs : List ℕ}
    (hv : ∀ k ∈ vs, r+step*k ∈ exceptionIndices) {lo width : ℕ}
    (h : tightCovers step r table vs lo width = true) {k : ℕ} (hlo : lo ≤ k)
    (hhi : k < lo+width) : GoodIndex step r k := by
  have he : tightBand step r table lo width ||| maskOf lo width vs = lowMask width :=
    of_decide_eq_true h
  have hi : k-lo < width := by omega
  have hbit := congrArg (fun b : ℕ => b.testBit (k-lo)) he
  rw [Nat.testBit_or,lowMask,Nat.testBit_two_pow_sub_one,decide_eq_true hi,
    Bool.or_eq_true] at hbit
  have hsum : lo+(k-lo)=k := by omega
  rcases hbit with hbit | hbit
  · left
    have hs := tightBand_sound hr ht lo width (k-lo) hbit
    rwa [hsum] at hs
  · right
    have hs := maskOf_sound hbit
    rw [hsum] at hs
    exact hv k hs

def tightBlocks (step r : ℕ) (table : ℕ → ℕ) (vs : List ℕ) :
    ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | k+1, lo, remaining =>
    let width := min remaining blockWidth
    tightCovers step r table vs lo width &&
      tightBlocks step r table vs k (lo+width) (remaining-width)

def tightRange (step r : ℕ) (table : ℕ → ℕ) (lo len : ℕ) : Bool :=
  tightBlocks step r table (strideExceptions step r) ((len+blockWidth-1)/blockWidth) lo len

theorem tightBlocks_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (ht : ∀ a < step, PairBucketSound step a (table a)) {vs : List ℕ}
    (hv : ∀ k ∈ vs, r+step*k ∈ exceptionIndices) {count lo len : ℕ}
    (hcap : len ≤ count*blockWidth) (h : tightBlocks step r table vs count lo len = true) :
    IntervalCovered step r lo (lo+len) := by
  induction count generalizing lo len with
  | zero =>
    intro i hlo hhi
    simp at hcap
    omega
  | succ count ih =>
    rw [tightBlocks, Bool.and_eq_true] at h
    intro i hlo hhi
    by_cases hnear : i < lo+min len blockWidth
    · exact tightCovers_sound hr ht hv h.1 hlo hnear
    · have h' : len-min len blockWidth ≤ count*blockWidth := by
        rw [Nat.succ_mul] at hcap
        by_cases hw : len ≤ blockWidth
        · rw [Nat.min_eq_left hw,Nat.sub_self]
          exact Nat.zero_le _
        · rw [Nat.min_eq_right (by omega : blockWidth ≤ len)]
          omega
      exact ih h' h.2 i (by omega) (by omega)

theorem tightRange_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (ht : ∀ a < step, PairBucketSound step a (table a)) {lo len : ℕ}
    (h : tightRange step r table lo len = true) :
    IntervalCovered step r lo (lo+len) := by
  have hcap : len ≤ ((len+blockWidth-1)/blockWidth)*blockWidth := by
    unfold blockWidth
    omega
  exact tightBlocks_sound hr ht (fun _ hm => strideException_sound hm) hcap h


end A271775MultiplicityBits
