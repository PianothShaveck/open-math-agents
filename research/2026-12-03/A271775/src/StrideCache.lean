import ProjectedCover
import StrideData81
import StrideData231

namespace A271775MultiplicityBits

def sqChecked (step : ℕ) (sq : ℕ → ℕ → ℕ) : Prop :=
  ∀ r : Fin step, ∀ p : Fin 2, sq r.val p.val = buckets step r.val p.val

theorem sqChecked_sound {step sq} (h : sqChecked step sq) :
    ∀ a < step, ∀ p < 2, SquareBucketSound step a p (sq a p) := by
  intro a ha p hp
  rw [h ⟨a,ha⟩ ⟨p,hp⟩]
  exact buckets_sound _ _ _ hp

def pairChecked (step : ℕ) (sq : ℕ → ℕ → ℕ) (pairs : ℕ → ℕ) (lo width : ℕ) : Bool :=
  (List.range' lo width).all fun r => decide
    (pairs r = buildPairTableRow step r (sq))

theorem pairChecked_sound {step sq pairs lo width} (hsq : sqChecked step sq)
    (h : pairChecked step sq pairs lo width = true)
    {r : ℕ} (hlo : lo ≤ r) (hhi : r < lo+width) (hr : r < step) :
    PairBucketSound step r (pairs r) := by
  have he := of_decide_eq_true (List.all_eq_true.mp h r
    (List.mem_range'.2 ⟨r-lo,by omega,by omega⟩))
  rw [he]
  exact buildPairTableRow_sound hr (sqChecked_sound hsq)

def bandChecked (step r : ℕ) (table : ℕ → ℕ) (lo width : ℕ) : Bool :=
  decide (strideBand step r table lo width = lowMask width)

theorem bandChecked_sound {step r : ℕ} (hr : r < step) {table : ℕ → ℕ}
    (ht : ∀ a < step, PairBucketSound step a (table a)) {lo width : ℕ}
    (h : bandChecked step r table lo width = true) {k : ℕ} (hlo : lo ≤ k)
    (hhi : k < lo+width) : Double (2*(r+step*k)+1) := by
  have he : strideBand step r table lo width = lowMask width := of_decide_eq_true h
  have hi : k-lo < width := by omega
  have hb : (strideBand step r table lo width).testBit (k-lo) = true := by
    rw [he,lowMask,Nat.testBit_two_pow_sub_one]
    exact decide_eq_true hi
  have hs := strideBand_sound hr ht lo width (k-lo) hb
  rwa [show lo+(k-lo)=k by omega] at hs

end A271775MultiplicityBits
