import DensePairData

namespace A271775MultiplicityBits

def denseFastBand (lo width : ℕ) : ℕ :=
  let first := max (sqrtBound (lo-1000000)) (sqrtBound (lo/2))
  let last := sqrtBound (lo+width-1)
  force (fun pairs =>
    force (fun mask =>
      saturateStride 1 0 (fun _ => pairs) lo width mask (last+1-first) first 0 0)
      (lowMask width)) densePairs

theorem denseFastBand_sound (ht : ∀ a < 1, PairBucketSound 1 a densePairs)
    (lo width : ℕ) : DoubleStrideSound 1 0 lo (denseFastBand lo width) := by
  simp only [denseFastBand,force_eq]
  exact saturateStride_sound (by decide) ht _ _ _ _ _ _ _
    (by simp [FirstStrideSound]) (by simp [DoubleStrideSound])

def denseFastChecked (lo width : ℕ) : Bool :=
  decide (denseFastBand lo width ||| maskOf lo width exceptionIndices = lowMask width)

theorem denseFastChecked_sound (ht : ∀ a < 1, PairBucketSound 1 a densePairs)
    {lo width : ℕ} (h : denseFastChecked lo width = true) :
    IntervalCovered 1 0 lo (lo+width) := by
  intro k hlo hhi
  have he := of_decide_eq_true h
  change denseFastBand lo width ||| maskOf lo width exceptionIndices = lowMask width at he
  have hi : k-lo < width := by omega
  have hbit := congrArg (fun b : ℕ => b.testBit (k-lo)) he
  rw [Nat.testBit_or,lowMask,Nat.testBit_two_pow_sub_one,decide_eq_true hi,
    Bool.or_eq_true] at hbit
  have hsum : lo+(k-lo)=k := by omega
  rcases hbit with hbit | hbit
  · left
    have hs := denseFastBand_sound ht lo width (k-lo) hbit
    rwa [hsum] at hs
  · right
    have hs := maskOf_sound hbit
    simpa [hsum] using hs

end A271775MultiplicityBits
