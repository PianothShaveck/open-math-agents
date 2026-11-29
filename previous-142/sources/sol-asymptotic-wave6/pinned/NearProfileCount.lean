module

public import NearProfileCore
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Ring.Finset

@[expose] public section
namespace Erdos142WaveSix.Near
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

private lemma lowerCols_sum : ∑ i ∈ range 20000000, lowerCols i = 3999693627540193356 := by
  have s0 := sum_segment lowerCols 0 16818289 2981546138835502752 34560000000 (16972) (by
    intro i hi
    unfold lowerCols L W
    omega) (by norm_num)
  have s1 := sum_segment lowerCols 16818289 3181711 1018147488704690604 319999990164 (0) (by
    intro i hi
    unfold lowerCols L W
    omega) (by norm_num)
  simp only [Nat.zero_add] at s0
  exact (sum_join lowerCols 16818289 3181711 _ _ s0 s1)

private lemma posCols_sum : ∑ i ∈ range 16818287, posCols i = 1627907688153122080 := by
  have s0 := sum_segment posCols 0 6372849 737211134490768336 88640000000 (8486) (by
    intro i hi
    unfold posCols P U V
    omega) (by norm_num)
  have s1 := sum_segment posCols 6372849 2036295 290620007868998880 142719992864 (0) (by
    intro i hi
    unfold posCols P U V
    omega) (by norm_num)
  have s2 := sum_segment posCols 8409144 8409143 600076545793354864 142719991060 (-16972) (by
    intro i hi
    unfold posCols P U V
    omega) (by norm_num)
  simp only [Nat.zero_add] at s0
  exact (sum_join posCols 8409144 8409143 _ _ (sum_join posCols 6372849 2036295 _ _ s0 s1) s2)

private lemma negCols_sum : ∑ i ∈ range 16818287, negCols i = 2157283667022608342 := by
  have s0 := sum_segment negCols 0 4082018 803014540809270952 196719990164 (0) (by
    intro i hi
    unfold negCols M V U
    omega) (by norm_num)
  have s1 := sum_segment negCols 4082018 2290831 428385382627326306 196719985416 (-8486) (by
    intro i hi
    unfold negCols M V U
    omega) (by norm_num)
  have s2 := sum_segment negCols 6372849 10445438 925883743586011084 177279989800 (-16972) (by
    intro i hi
    unfold negCols M V U
    omega) (by norm_num)
  simp only [Nat.zero_add] at s0
  exact (sum_join negCols 6372849 10445438 _ _ (sum_join negCols 4082018 2290831 _ _ s0 s1) s2)

private lemma sigma_card (n r x : ℕ) (f : ℕ → ℕ) (h : ∑ i ∈ range n, f i = x) :
    Fintype.card (Σ i : Fin n, Fin r × Fin (f i)) = r*x := by
  simp only [Fintype.card_sigma,Fintype.card_prod,Fintype.card_fin,← Finset.mul_sum,
    ← Finset.sum_range,h]

private lemma union_card (A B C : Type) [Fintype A] [Fintype B] [Fintype C]
    (a b c : ℕ) (ha : Fintype.card A = a) (hb : Fintype.card B = b) (hc : Fintype.card C = c) :
    Fintype.card (A ⊕ B ⊕ C) = a+(b+c) := by
  simp only [Fintype.card_sum,ha,hb,hc]

lemma cell_card : Fintype.card CellIndex=308800000000000000000*7784884982715923778 := by
  calc
    _ = 308800000000000000000*3999693627540193356+(308800000000000000000*1627907688153122080+308800000000000000000*2157283667022608342) :=
      union_card LowerIndex PositiveIndex NegativeIndex _ _ _
        (sigma_card _ 308800000000000000000 _ lowerCols lowerCols_sum)
        (sigma_card _ 308800000000000000000 _ posCols posCols_sum)
        (sigma_card _ 308800000000000000000 _ negCols negCols_sum)
    _ = _ := by decide

end
end Erdos142WaveSix.Near
