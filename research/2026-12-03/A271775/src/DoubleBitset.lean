import Bitset

namespace A271775MultiplicityBits


def GapZero (u y : ℕ) : Prop :=
  ∃ z w, z ≤ y ∧ z ≤ w ∧ 2*y^2 + z^2+w^2 = u

def Double (u : ℕ) : Prop :=
  ∃ y y', y < y' ∧ GapZero u y ∧ GapZero u y'

theorem gap_zero' {y u z w : ℕ} (hzy : z ≤ y) (hs : 2*y^2 + z^2+w^2 = u) :
    GapZero u y := by
  rcases le_total z w with hzw | hwz
  · exact ⟨z,w,hzy,hzw,hs⟩
  · exact ⟨w,z,hwz.trans hzy,hwz,by omega⟩

theorem row_sound {lo width y b : ℕ} (hb : PairSound y b) {i : ℕ}
    (hi : (aligned lo width y b).testBit i = true) : GapZero (2*(lo+i)+1) y := by
  unfold aligned at hi
  rw [Nat.testBit_and, Bool.and_eq_true] at hi
  obtain ⟨hi, _⟩ := hi
  by_cases h : lo ≤ y^2
  · rw [if_pos h, Nat.testBit_shiftLeft, Bool.and_eq_true] at hi
    obtain ⟨hl, hb'⟩ := hi
    have hp : y^2-lo ≤ i := of_decide_eq_true hl
    obtain ⟨z,w,hz,hw⟩ := hb _ hb'
    exact gap_zero' (w := w) hz (by omega)
  · rw [if_neg h, Nat.testBit_shiftRight] at hi
    obtain ⟨z,w,hz,hw⟩ := hb _ hi
    exact gap_zero' (w := w) hz (by omega)

def FirstSound (lo y b : ℕ) : Prop :=
  ∀ i, b.testBit i = true → ∃ t < y, GapZero (2*(lo+i)+1) t

def DoubleSound (lo b : ℕ) : Prop :=
  ∀ i, b.testBit i = true → Double (2*(lo+i)+1)

def saturate (evenBits oddBits full lo width mask : ℕ) :
    ℕ → ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, _, second => second
  | k+1, y, b, first, second =>
    if second = mask then second else
      force (fun next =>
        force (fun row =>
          force (fun newFirst =>
            force (saturate evenBits oddBits full lo width mask k (y+1) next newFirst)
              (second ||| (first &&& row))) (first ||| row))
          (aligned lo width y next))
        (if 2828 ≤ y then full else b ||| pairRow evenBits oddBits y)

theorem saturate_sound {evenBits oddBits full : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits)
    (hfull : PairSound 2828 full) (lo width mask k y b f s : ℕ)
    (hb : PairSound y b) (hf : FirstSound lo y f) (hs : DoubleSound lo s) :
    DoubleSound lo (saturate evenBits oddBits full lo width mask k y b f s) := by
  induction k generalizing y b f s with
  | zero => exact hs
  | succ k ih =>
    rw [saturate]
    split
    · exact hs
    simp only [force_eq]
    have hn : PairSound y (if 2828 ≤ y then full else b ||| pairRow evenBits oddBits y) := by
      split
      · exact pair_le (by assumption) hfull
      · exact pair_or hb (pairRow_sound he ho)
    apply ih _ _ _ _ (pair_le (Nat.le_succ y) hn)
    · intro i hi
      rw [Nat.testBit_or, Bool.or_eq_true] at hi
      rcases hi with h | h
      · obtain ⟨t,ht,ht'⟩ := hf i h
        exact ⟨t,by omega,ht'⟩
      · exact ⟨y,Nat.lt_succ_self y,row_sound hn h⟩
    · intro i hi
      rw [Nat.testBit_or, Bool.or_eq_true] at hi
      rcases hi with h | h
      · exact hs i h
      · rw [Nat.testBit_and, Bool.and_eq_true] at h
        obtain ⟨t,ht,ht'⟩ := hf i h.1
        exact ⟨t,y,ht,ht',row_sound hn h.2⟩

def bandDouble (evenBits oddBits full lo width : ℕ) : ℕ :=
  let first := sqrtBound (lo-8000000)
  let last := sqrtBound (lo+width-1)
  force (fun mask => force (fun b =>
    saturate evenBits oddBits full lo width mask (last+1-first) first b 0 0)
    (if 2828 ≤ first then full else pairs evenBits oddBits first))
    (lowMask width)

theorem bandDouble_sound {evenBits oddBits full : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits) (hfull : PairSound 2828 full)
    (lo width : ℕ) : DoubleSound lo (bandDouble evenBits oddBits full lo width) := by
  simp only [bandDouble, force_eq]
  apply saturate_sound he ho hfull
  · split
    · exact pair_le (by assumption) hfull
    · exact pairs_sound he ho _
  · simp [FirstSound]
  · simp [DoubleSound]

end A271775MultiplicityBits
