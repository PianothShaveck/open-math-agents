import StrideCache
import ExceptionData

namespace A271775MultiplicityBits

def strideExceptions (step r : ℕ) : List ℕ :=
  exceptionIndices.filterMap fun i => if i%step = r then some (i/step) else none

theorem strideException_sound {step r k : ℕ} (h : k ∈ strideExceptions step r) :
    r+step*k ∈ exceptionIndices := by
  obtain ⟨i,hi,he⟩ := List.mem_filterMap.mp h
  split at he
  · rename_i hmod
    have hk : i/step = k := Option.some.inj he
    rwa [← hmod,← hk,Nat.mod_add_div]
  · simp at he

def maskOf (lo width : ℕ) : List ℕ → ℕ
  | [] => 0
  | k::ks =>
    (if lo ≤ k ∧ k < lo+width then (1:ℕ) <<< (k-lo) else 0) ||| maskOf lo width ks

theorem maskOf_sound {lo width : ℕ} {ks : List ℕ} {i : ℕ}
    (h : (maskOf lo width ks).testBit i = true) : lo+i ∈ ks := by
  induction ks with
  | nil => simp [maskOf] at h
  | cons k ks ih =>
    rw [maskOf,Nat.testBit_or,Bool.or_eq_true] at h
    rcases h with h | h
    · split at h
      · rename_i hk
        rw [Nat.testBit_shiftLeft,Bool.and_eq_true] at h
        have hle := of_decide_eq_true h.1
        have hz := Nat.testBit_one_eq_true_iff_self_eq_zero.mp h.2
        exact List.mem_cons.mpr (Or.inl (by omega))
      · simp at h
    · exact List.mem_cons_of_mem _ (ih h)

def GoodIndex (step r k : ℕ) : Prop :=
  Double (2*(r+step*k)+1) ∨ (r+step*k) ∈ exceptionIndices

def covers (step r : ℕ) (table : ℕ → ℕ) (vs : List ℕ) (lo width : ℕ) : Bool :=
  decide (strideBand step r table lo width ||| maskOf lo width vs = lowMask width)

theorem covers_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (ht : ∀ a < step, PairBucketSound step a (table a)) {vs : List ℕ}
    (hv : ∀ k ∈ vs, r+step*k ∈ exceptionIndices) {lo width : ℕ}
    (h : covers step r table vs lo width = true) {k : ℕ} (hlo : lo ≤ k)
    (hhi : k < lo+width) : GoodIndex step r k := by
  have he : strideBand step r table lo width ||| maskOf lo width vs = lowMask width :=
    of_decide_eq_true h
  have hi : k-lo < width := by omega
  have hbit := congrArg (fun b : ℕ => b.testBit (k-lo)) he
  rw [Nat.testBit_or,lowMask,Nat.testBit_two_pow_sub_one,decide_eq_true hi,
    Bool.or_eq_true] at hbit
  have hsum : lo+(k-lo)=k := by omega
  rcases hbit with hbit | hbit
  · left
    have hs := strideBand_sound hr ht lo width (k-lo) hbit
    rwa [hsum] at hs
  · right
    have hs := maskOf_sound hbit
    rw [hsum] at hs
    exact hv k hs

def blockWidth : ℕ := 65536

def checkBlocks (step r : ℕ) (table : ℕ → ℕ) (vs : List ℕ) :
    ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | k+1, lo, remaining =>
    let width := min remaining blockWidth
    covers step r table vs lo width &&
      checkBlocks step r table vs k (lo+width) (remaining-width)

def checkRange (step r : ℕ) (table : ℕ → ℕ) (lo len : ℕ) : Bool :=
  checkBlocks step r table (strideExceptions step r) ((len+blockWidth-1)/blockWidth) lo len

def IntervalCovered (step r lo hi : ℕ) : Prop :=
  ∀ k, lo ≤ k → k < hi → GoodIndex step r k

theorem blocks_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (ht : ∀ a < step, PairBucketSound step a (table a)) {vs : List ℕ}
    (hv : ∀ k ∈ vs, r+step*k ∈ exceptionIndices) {count lo len : ℕ}
    (hcap : len ≤ count*blockWidth) (h : checkBlocks step r table vs count lo len = true) :
    IntervalCovered step r lo (lo+len) := by
  induction count generalizing lo len with
  | zero =>
    intro i hlo hhi
    simp at hcap
    omega
  | succ count ih =>
    rw [checkBlocks, Bool.and_eq_true] at h
    intro i hlo hhi
    by_cases hnear : i < lo+min len blockWidth
    · exact covers_sound hr ht hv h.1 hlo hnear
    · have h' : len-min len blockWidth ≤ count*blockWidth := by
        rw [Nat.succ_mul] at hcap
        by_cases hw : len ≤ blockWidth
        · rw [Nat.min_eq_left hw,Nat.sub_self]
          exact Nat.zero_le _
        · rw [Nat.min_eq_right (by omega : blockWidth ≤ len)]
          omega
      exact ih h' h.2 i (by omega) (by omega)

theorem range_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (ht : ∀ a < step, PairBucketSound step a (table a)) {lo len : ℕ}
    (h : checkRange step r table lo len = true) :
    IntervalCovered step r lo (lo+len) := by
  have hcap : len ≤ ((len+blockWidth-1)/blockWidth)*blockWidth := by
    unfold blockWidth
    omega
  exact blocks_sound hr ht (fun _ hm => strideException_sound hm) hcap h

theorem joinCoverage {step r lo mid hi : ℕ}
    (a : IntervalCovered step r lo mid) (b : IntervalCovered step r mid hi) :
    IntervalCovered step r lo hi := by
  intro k hlo hhi
  by_cases h : k < mid
  · exact a k hlo h
  · exact b k (by omega) hhi

def PairInterval (step : ℕ) (pairs : ℕ → ℕ) (lo hi : ℕ) : Prop :=
  ∀ r, lo ≤ r → r < hi → r < step → PairBucketSound step r (pairs r)

theorem joinPairInterval {step pairs lo mid hi}
    (left : PairInterval step pairs lo mid) (right : PairInterval step pairs mid hi) :
    PairInterval step pairs lo hi := by
  intro r hlo hhi hr
  by_cases h : r < mid
  · exact left r hlo h hr
  · exact right r (by omega) hhi hr

end A271775MultiplicityBits
