module

public import SignedProfileCore
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Ring.Finset

@[expose] public section
namespace Erdos142WaveSix
noncomputable section
open Finset in
private lemma sum_segment (f : ℕ → ℕ) (a n total : ℕ) (v d : ℤ)
    (ha : ∀ i < n, (f (a+i):ℤ) = v+d*i)
    (hv : 2*(total:ℤ)=2*n*v+d*n*((n:ℤ)-1)) :
    ∑ i ∈ range n, f (a+i) = total := by
  have H (k : ℕ) (hk : k ≤ n) :
      2*((∑ i ∈ range k, f (a+i):ℕ):ℤ) = 2*k*v+d*k*((k:ℤ)-1) := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [sum_range_succ, Nat.cast_add, mul_add, ih (by omega), ha k (by omega)]
      push_cast
      ring
  have := H n le_rfl
  omega


open Finset

private lemma sum_join (f : ℕ → ℕ) (a b x y : ℕ)
    (h : ∑ i ∈ range a, f i = x) (h' : ∑ i ∈ range b, f (a+i) = y) :
    ∑ i ∈ range (a+b), f i = x+y := (sum_range_add f a b).trans (congrArg₂ (·+·) h h')

private lemma lowerCols_sum : ∑ i ∈ range 30464, lowerCols i = 259785657344 := by
  have s0 := sum_segment lowerCols 0 25600 193403750400 1462272 (476) (by
    intro i hi
    unfold lowerCols L W
    omega) (by norm_num)
  have s1 := sum_segment lowerCols 25600 4864 66381906944 13647596 (0) (by
    intro i hi
    unfold lowerCols L W
    omega) (by norm_num)
  simp only [Nat.zero_add] at s0
  exact (sum_join lowerCols 25600 4864 _ _ s0 s1)

private lemma posCols_sum : ∑ i ∈ range 25599, posCols i = 105715497472 := by
  have s0 := sum_segment posCols 0 9728 48008156672 3777536 (238) (by
    intro i hi
    unfold posCols P U V
    omega) (by norm_num)
  have s1 := sum_segment posCols 9728 3072 18716467200 6092600 (0) (by
    intro i hi
    unfold posCols P U V
    omega) (by norm_num)
  have s2 := sum_segment posCols 12800 12799 38990873600 6092324 (-476) (by
    intro i hi
    unfold posCols P U V
    omega) (by norm_num)
  simp only [Nat.zero_add] at s0
  exact (sum_join posCols 12800 12799 _ _ (sum_join posCols 9728 3072 _ _ s0 s1) s2)

private lemma negCols_sum : ∑ i ∈ range 25599, negCols i = 140216100352 := by
  have s0 := sum_segment negCols 0 6145 51665857260 8407788 (0) (by
    intro i hi
    unfold negCols M V U
    omega) (by norm_num)
  have s1 := sum_segment negCols 6145 3583 28596969236 8407550 (-238) (by
    intro i hi
    unfold negCols M V U
    omega) (by norm_num)
  have s2 := sum_segment negCols 9728 15871 59953273856 7554596 (-476) (by
    intro i hi
    unfold negCols M V U
    omega) (by norm_num)
  simp only [Nat.zero_add] at s0
  exact (sum_join negCols 9728 15871 _ _ (sum_join negCols 6145 3583 _ _ s0 s1) s2)

private lemma sigma_card (n r x : ℕ) (f : ℕ → ℕ) (h : ∑ i ∈ range n, f i = x) :
    Fintype.card (Σ i : Fin n, Fin r × Fin (f i)) = r*x := by
  simp only [Fintype.card_sigma,Fintype.card_prod,Fintype.card_fin,← Finset.mul_sum,
    ← Finset.sum_range,h]

private lemma union_card (A B C : Type) [Fintype A] [Fintype B] [Fintype C]
    (a b c : ℕ) (ha : Fintype.card A = a) (hb : Fintype.card B = b) (hc : Fintype.card C = c) :
    Fintype.card (A ⊕ B ⊕ C) = a+(b+c) := by
  simp only [Fintype.card_sum,ha,hb,hc]

lemma cell_card : Fintype.card CellIndex=999998*505717255168 := by
  calc
    _ = 999998*259785657344+(999998*105715497472+999998*140216100352) :=
      union_card LowerIndex PositiveIndex NegativeIndex _ _ _
        (sigma_card _ 999998 _ lowerCols lowerCols_sum)
        (sigma_card _ 999998 _ posCols posCols_sum)
        (sigma_card _ 999998 _ negCols negCols_sum)
    _ = _ := by decide

end
end Erdos142WaveSix
