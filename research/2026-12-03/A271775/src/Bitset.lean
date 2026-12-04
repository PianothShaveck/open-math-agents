import Mathlib.Data.Nat.Bitwise

namespace A271775MultiplicityBits

def force {α : Type} (f : ℕ → α) (v : ℕ) : α :=
  match v with
  | 0 => f 0
  | k + 1 => f (k + 1)

theorem force_eq {α : Type} (f : ℕ → α) (v : ℕ) : force f v = f v := by
  cases v <;> rfl

def lowMask (bits : ℕ) : ℕ := 2^bits - 1

def SquareSound (parity mask : ℕ) : Prop :=
  ∀ i, mask.testBit i = true → ∃ w, w % 2 = parity ∧ w^2 / 2 = i

def squareLoop : ℕ → ℕ → ℕ → ℕ
  | 0, _, acc => acc
  | k + 1, w, acc =>
    force (squareLoop k (w + 2)) (acc ||| ((1 : ℕ) <<< (w^2 / 2)))

theorem squareLoop_sound (parity k w acc : ℕ) (hw : w % 2 = parity)
    (hacc : SquareSound parity acc) : SquareSound parity (squareLoop k w acc) := by
  induction k generalizing w acc with
  | zero => exact hacc
  | succ k ih =>
    rw [squareLoop, force_eq]
    apply ih _ _ (by omega)
    intro i hi
    rw [Nat.testBit_or, Bool.or_eq_true] at hi
    rcases hi with h | h
    · exact hacc i h
    · rw [Nat.testBit_shiftLeft, Bool.and_eq_true] at h
      obtain ⟨hl, ht⟩ := h
      have hzero := Nat.testBit_one_eq_true_iff_self_eq_zero.mp ht
      exact ⟨w, hw, by have := of_decide_eq_true hl; omega⟩

def squaresEven : ℕ := squareLoop 2001 0 0
def squaresOdd : ℕ := squareLoop 2000 1 0

theorem squaresEven_sound : SquareSound 0 squaresEven :=
  squareLoop_sound _ _ _ _ rfl (by simp [SquareSound])

theorem squaresOdd_sound : SquareSound 1 squaresOdd :=
  squareLoop_sound _ _ _ _ rfl (by simp [SquareSound])

def PairSound (maxZ mask : ℕ) : Prop :=
  ∀ i, mask.testBit i = true → ∃ z w, z ≤ maxZ ∧ z^2 + w^2 = 2*i+1

def pairRow (evenBits oddBits z : ℕ) : ℕ :=
  (((if z % 2 = 0 then oddBits else evenBits) <<< (z^2 / 2)) &&& lowMask 8000000)

private theorem sq_mod_two (x : ℕ) : x^2 % 2 = x%2 := by
  rw [Nat.pow_mod]
  have h : x%2 = 0 ∨ x%2 = 1 := by omega
  rcases h with h | h <;> simp [h]

theorem pairRow_sound {evenBits oddBits z : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits) :
    PairSound z (pairRow evenBits oddBits z) := by
  intro i hi
  unfold pairRow at hi
  rw [Nat.testBit_and, Bool.and_eq_true, Nat.testBit_shiftLeft, Bool.and_eq_true] at hi
  obtain ⟨⟨hlt, hbit⟩, _⟩ := hi
  have hle : z^2 / 2 ≤ i := of_decide_eq_true hlt
  by_cases hz : z%2 = 0
  · rw [if_pos hz] at hbit
    obtain ⟨w, hw, hs⟩ := ho _ hbit
    have hz' := sq_mod_two z
    have hw' := sq_mod_two w
    exact ⟨z, w, le_rfl, by omega⟩
  · rw [if_neg hz] at hbit
    obtain ⟨w, hw, hs⟩ := he _ hbit
    have hz' := sq_mod_two z
    have hw' := sq_mod_two w
    exact ⟨z, w, le_rfl, by omega⟩

theorem pair_le {m n b : ℕ} (hmn : m ≤ n) (h : PairSound m b) : PairSound n b := by
  intro i hi
  obtain ⟨z,w,hz,hw⟩ := h i hi
  exact ⟨z,w,hz.trans hmn,hw⟩

theorem pair_or {m a b : ℕ} (ha : PairSound m a) (hb : PairSound m b) :
    PairSound m (a ||| b) := by
  intro i hi
  rw [Nat.testBit_or, Bool.or_eq_true] at hi
  exact hi.elim (ha i) (hb i)

def pairLoop (evenBits oddBits : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, b => b
  | k + 1, z, b =>
    force (pairLoop evenBits oddBits k (z+1)) (b ||| pairRow evenBits oddBits z)

theorem pairLoop_sound {evenBits oddBits : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits)
    (limit k z b : ℕ) (hbound : z + k ≤ limit+1) (hb : PairSound limit b) :
    PairSound limit (pairLoop evenBits oddBits k z b) := by
  induction k generalizing z b with
  | zero => exact hb
  | succ k ih =>
    rw [pairLoop, force_eq]
    apply ih _ _ (by omega)
    exact pair_or hb (pair_le (by omega) (pairRow_sound he ho))

def pairs (evenBits oddBits maxZ : ℕ) : ℕ := pairLoop evenBits oddBits (maxZ+1) 0 0

theorem pairs_sound {evenBits oddBits : ℕ}
    (he : SquareSound 0 evenBits) (ho : SquareSound 1 oddBits) (maxZ : ℕ) :
    PairSound maxZ (pairs evenBits oddBits maxZ) :=
  pairLoop_sound he ho _ _ _ _ (by omega) (by simp [PairSound])

def aligned (lo width y b : ℕ) : ℕ :=
  (if lo ≤ y^2 then b <<< (y^2-lo) else b >>> (lo-y^2)) &&& lowMask width

/-- This search only sets loop bounds. The soundness proof works with any bounds. -/
def sqrtLoop (n : ℕ) : ℕ → ℕ → ℕ
  | 0, x => x
  | k+1, x =>
    let t := x + 2^k
    sqrtLoop n k (if t*t ≤ n then t else x)

def sqrtBound (n : ℕ) : ℕ := sqrtLoop n 16 0

end A271775MultiplicityBits
