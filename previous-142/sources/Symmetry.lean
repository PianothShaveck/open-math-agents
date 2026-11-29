import FormalConjectures.ErdosProblems.«142»

/-! A weighted certificate for reflection-symmetric five-term progression-free sets.
    The positive distances of the selected reflection pairs from the midpoint 59
    form a finite set. If the midpoint belongs to the original set, each
    positive-difference progression forbids selecting all of its nonzero distances. -/
namespace Erdos142Symmetry
open Finset

abbrev Row := ℕ × ℕ × ℕ

def sites (r : Row) : Finset ℕ :=
  if r.2.1 = 0 then {r.1}
  else ((range 5).image (fun j => (r.1 + j * r.2.1).dist 59)).erase 0

def cap (r : Row) : ℕ :=
  if r.2.1 = 0 then 1 else (sites r).card - 1

def weight (rows : List Row) (i : ℕ) : ℕ :=
  (rows.map (fun r => if i ∈ sites r then r.2.2 else 0)).sum

def capacity (rows : List Row) (Y : Finset ℕ) : ℕ :=
  (rows.map (fun r => (cap r - (Y ∩ sites r).card) * r.2.2)).sum

theorem count_weight (A Y : Finset ℕ) (rows : List Row)
    (bounds : ∀ r ∈ rows, (A ∩ sites r).card ≤ cap r - (Y ∩ sites r).card) :
    ∑ i ∈ A, weight rows i ≤ capacity rows Y := by
  induction rows with
  | nil => simp [weight, capacity]
  | cons r rows ih =>
    have h := bounds r (by simp)
    have hrest := ih (fun q hq => bounds q (by simp [hq]))
    simp only [weight, List.map_cons, List.sum_cons, capacity] at hrest ⊢
    rw [sum_add_distrib]
    apply Nat.add_le_add _ hrest
    rw [sum_ite_mem]
    simpa using Nat.mul_le_mul_right r.2.2 h

/-- A selected subset of the positive distances must satisfy a certificate for
    the branch where the distances in Y are present and those in Z are absent. -/
theorem apply_certificate (D Y Z : Finset ℕ) (rows : List Row) (scale : ℕ)
    (rangeD : D ⊆ Icc 1 58) (yes : Y ⊆ D) (no : Disjoint D Z)
    (valid : ∀ r ∈ rows, (D ∩ sites r).card ≤ cap r)
    (cover : ∀ i ∈ Icc 1 58 \ (Y ∪ Z), scale ≤ weight rows i)
    (strict : capacity rows Y < (34 - Y.card) * scale) : D.card < 34 := by
  let A := D \ Y
  have upper := count_weight A Y rows (by
    intro r hr
    have sub : Y ∩ sites r ⊆ D ∩ sites r := inter_subset_inter_right yes
    have eq : A ∩ sites r = (D ∩ sites r) \ (Y ∩ sites r) := by
      ext i
      simp [A]
      tauto
    rw [eq, card_sdiff_of_subset sub]
    exact Nat.sub_le_sub_right (valid r hr) _)
  have lower : A.card * scale ≤ ∑ i ∈ A, weight rows i := by
    calc
      _ = ∑ _ ∈ A, scale := by simp
      _ ≤ _ := by
        apply sum_le_sum
        intro i hi
        obtain ⟨hd, hy⟩ := mem_sdiff.mp hi
        exact cover i (mem_sdiff.mpr ⟨rangeD hd, by simp [hy, disjoint_left.mp no hd]⟩)
  have cardA : A.card = D.card - Y.card := card_sdiff_of_subset yes
  by_contra! h
  have ge := Nat.mul_le_mul_right scale (Nat.sub_le_sub_right h Y.card)
  rw [cardA] at lower
  omega

/-- The local constraints hold whenever the selected midpoint and its pairs
    contain no five-term progression in the interval. -/
theorem row_valid (D : Finset ℕ) (r : Row)
    (h : ∀ a d : ℕ, 0 < a → 0 < d → a + 4*d ≤ 117 →
      ¬ ∀ j : Fin 5, (a + (j : ℕ)*d).dist 59 ∈ insert 0 D)
    (good : r.2.1 = 0 ∨ 0 < r.1 ∧ r.1 + 4*r.2.1 ≤ 117) :
    (D ∩ sites r).card ≤ cap r := by
  rcases r with ⟨a, d, w⟩
  by_cases hz : d = 0
  · simpa [sites, cap, hz] using (card_le_card (inter_subset_right (s₁ := D) (s₂ := ({a} : Finset ℕ))))
  · have ha := good.resolve_left hz
    have fail : ¬sites (a,d,w) ⊆ D := by
      intro sub
      apply h a d ha.1 (Nat.pos_of_ne_zero hz) ha.2
      intro j
      by_cases hj : (a + (j : ℕ)*d).dist 59 = 0
      · simp [hj]
      · apply mem_insert_of_mem
        apply sub
        simp only [sites, hz, if_false, mem_erase]
        exact ⟨hj, mem_image.mpr ⟨j, mem_range.mpr j.isLt, rfl⟩⟩
    have ss : D ∩ sites (a,d,w) ⊂ sites (a,d,w) := by
      refine Finset.ssubset_iff_subset_ne.mpr ⟨inter_subset_right, ?_⟩
      intro eq
      exact fail (eq ▸ (inter_subset_left (s₁ := D) (s₂ := sites (a,d,w))))
    have lt := card_lt_card ss
    simp only [cap, hz, if_false]
    omega

private def cert0 : List Row := [
  (36, 0, 5), (37, 0, 1), (54, 0, 4), (57, 1, 6), (53, 3, 3), (51, 4, 6),
  (49, 5, 6), (47, 6, 3), (45, 7, 6), (41, 9, 6), (35, 12, 2), (29, 15, 4),
  (27, 16, 6), (25, 17, 6), (21, 19, 6), (19, 20, 6), (17, 21, 5), (15, 22, 6),
  (13, 23, 6), (11, 24, 4), (9, 25, 6), (7, 26, 6), (3, 28, 6), (1, 29, 6),
  (44, 6, 2), (14, 18, 6), (4, 22, 6), (20, 9, 1), (6, 22, 1), (2, 22, 5),
  (5, 6, 1), (14, 2, 5), (10, 2, 1), (6, 2, 5), (2, 3, 1)]

private def cert1 : List Row := [
  (13, 0, 20), (31, 0, 2), (57, 1, 29), (53, 3, 18), (51, 4, 29), (49, 5, 29),
  (47, 6, 11), (45, 7, 29), (37, 11, 1), (35, 12, 18), (33, 13, 7), (29, 15, 29),
  (27, 16, 29), (25, 17, 29), (23, 18, 29), (21, 19, 27), (19, 20, 29), (17, 21, 20),
  (15, 22, 28), (13, 23, 29), (11, 24, 11), (9, 25, 29), (7, 26, 22), (5, 27, 14),
  (3, 28, 29), (1, 29, 29), (4, 22, 28), (8, 16, 2), (8, 24, 9), (16, 4, 6),
  (12, 4, 20), (4, 6, 1), (6, 5, 1), (12, 3, 1), (14, 2, 1), (6, 4, 20),
  (2, 5, 7), (8, 3, 2), (2, 4, 7), (6, 2, 1), (2, 3, 15)]

private def cert2 : List Row := [
  (57, 1, 230), (53, 3, 93), (51, 4, 230), (49, 5, 230), (47, 6, 137), (45, 7, 230),
  (37, 11, 53), (35, 12, 15), (33, 13, 140), (29, 15, 137), (27, 16, 230), (25, 17, 230),
  (23, 18, 230), (21, 19, 230), (19, 20, 230), (17, 21, 151), (15, 22, 177), (13, 23, 230),
  (11, 24, 215), (9, 25, 116), (7, 26, 90), (5, 27, 230), (3, 28, 230), (1, 29, 230),
  (44, 6, 93), (4, 22, 131), (6, 14, 13), (20, 9, 31), (8, 21, 47), (6, 22, 45),
  (2, 22, 45), (8, 10, 33), (2, 9, 15), (10, 6, 49), (2, 8, 52), (12, 4, 48),
  (4, 6, 10), (16, 2, 92), (2, 5, 79), (4, 4, 31), (6, 3, 53), (4, 2, 19),
  (6, 1, 61), (2, 2, 39)]

theorem folded_bound (D : Finset ℕ) (rangeD : D ⊆ Icc 1 58)
    (h : ∀ a d : ℕ, 0 < a → 0 < d → a + 4*d ≤ 117 →
      ¬ ∀ j : Fin 5, (a + (j : ℕ)*d).dist 59 ∈ insert 0 D) : D.card < 34 := by
  have go (rows : List Row) (Y Z : Finset ℕ) (scale : ℕ)
      (yes : Y ⊆ D) (no : Disjoint D Z)
      (good : ∀ r ∈ rows, r.2.1 = 0 ∨ 0 < r.1 ∧ r.1 + 4*r.2.1 ≤ 117)
      (cover : ∀ i ∈ Icc 1 58 \ (Y ∪ Z), scale ≤ weight rows i)
      (strict : capacity rows Y < (34 - Y.card) * scale) : D.card < 34 :=
    apply_certificate D Y Z rows scale rangeD yes no (fun r hr => row_valid D r h (good r hr)) cover strict
  by_cases h45 : 45 ∈ D
  · by_cases h9 : 9 ∈ D
    · apply go cert0 {45,9} ∅ 6 (by
        intro i hi
        simp only [mem_insert, mem_singleton] at hi
        rcases hi with rfl | rfl <;> assumption) (by simp) <;> decide +kernel
    · apply go cert1 {45} {9} 29 (by simpa using h45) (by simpa using h9) <;> decide +kernel
  · apply go cert2 ∅ {45} 230 (by simp) (by simpa using h45) <;> decide +kernel

private theorem five_forbidden (S : Finset ℕ) (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (a d : ℕ) (pos : 0 < d) : ¬ ∀ j : Fin 5, a + (j : ℕ) * d ∈ S := by
  intro allfive
  let P := (range 5).image (fun j => a + j*d)
  have cardP : P.card = 5 := by
    have inj : Set.InjOn (fun j : ℕ => a + j*d) ↑(range 5) := by
      intro i _ j _ eq
      exact Nat.eq_of_mul_eq_mul_right pos (Nat.add_left_cancel eq)
    simpa [P] using card_image_of_injOn inj
  have included : (P : Set ℕ) ⊆ S := by
    intro x hx
    obtain ⟨j, hj, rfl⟩ := mem_image.mp hx
    exact allfive ⟨j, mem_range.mp hj⟩
  have absurd := free P included (by
    refine ⟨a,d,?_,?_⟩
    · simpa using congrArg (fun n : ℕ => (n : ℕ∞)) cardP
    · ext x
      simp only [P, coe_image, Set.mem_image, mem_coe, mem_range, Set.mem_ofPred_eq, nsmul_eq_mul]
      constructor
      · rintro ⟨j, hj, rfl⟩
        exact ⟨j, by exact_mod_cast hj, rfl⟩
      · rintro ⟨j, hj, rfl⟩
        exact ⟨j, by exact_mod_cast hj, rfl⟩)
  norm_num at absurd

/-- A five-term-progression-free subset of [1,117] with 69 points cannot be
    invariant under reflection around 59. -/
theorem asymmetric_at_69 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (size : S.card = 69) :
    ¬ ∀ x ∈ Icc 1 117, (x ∈ S ↔ 118-x ∈ S) := by
  intro symm
  let D := (Icc 1 58).filter fun i => 59+i ∈ S
  have dRange : D ⊆ Icc 1 58 := filter_subset _ _
  let R := D.image (fun i => 59+i)
  let L := D.image (fun i => 59-i)
  have rcard : R.card = D.card := card_image_of_injOn (by
    intro i _ j _ h
    exact Nat.add_left_cancel h)
  have lcard : L.card = D.card := card_image_of_injOn (by
    intro i hi j hj h
    have bi := mem_Icc.mp (dRange hi)
    have bj := mem_Icc.mp (dRange hj)
    change 59 - i = 59 - j at h
    omega)
  have disj : Disjoint L R := by
    apply disjoint_left.mpr
    intro x xl xr
    obtain ⟨i, hi, rfl⟩ := mem_image.mp xl
    obtain ⟨j, hj, eq⟩ := mem_image.mp xr
    have lim := mem_Icc.mp (dRange hj)
    change 59 + j = 59-i at eq
    omega
  have erase_eq : S.erase 59 = L ∪ R := by
    ext x
    constructor
    · intro hx
      obtain ⟨hne, hs⟩ := mem_erase.mp hx
      have lim := mem_Icc.mp (inc hs)
      by_cases lo : x < 59
      · apply mem_union_left
        apply mem_image.mpr
        refine ⟨59-x, mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩, by omega⟩
        have hr := (symm x (inc hs)).mp hs
        convert hr using 1; omega
      · apply mem_union_right
        apply mem_image.mpr
        refine ⟨x-59, mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩, by omega⟩
        convert hs using 1; omega
    · intro hx
      rcases mem_union.mp hx with hl | hr
      · obtain ⟨i, hi, rfl⟩ := mem_image.mp hl
        have lim := mem_Icc.mp (dRange hi)
        have hs := (mem_filter.mp hi).2
        have mirrored := (symm (59+i) (inc hs)).mp hs
        apply mem_erase.mpr
        exact ⟨by omega, by convert mirrored using 1; omega⟩
      · obtain ⟨i, hi, rfl⟩ := mem_image.mp hr
        have lim := mem_Icc.mp (dRange hi)
        exact mem_erase.mpr ⟨by omega, (mem_filter.mp hi).2⟩
  have balance : (S.erase 59).card = D.card + D.card := by
    rw [erase_eq, card_union_of_disjoint disj, lcard, rcard]
  have middle : 59 ∈ S := by
    by_contra absent
    rw [erase_eq_of_notMem absent] at balance
    omega
  have pairs : D.card = 34 := by
    rw [card_erase_of_mem middle] at balance
    omega
  have folded := folded_bound D dRange (by
    intro a d ha hd limit contains
    apply five_forbidden S free a d hd
    intro j
    let x := a+(j : ℕ)*d
    have bx : x ≤ 117 := by
      have le4 : (j : ℕ) ≤ 4 := by omega
      have := Nat.mul_le_mul_right d le4
      dsimp [x]
      omega
    have hx : x.dist 59 ∈ insert 0 D := contains j
    by_cases lo : x ≤ 59
    · rw [Nat.dist_eq_sub_of_le lo] at hx
      rcases mem_insert.mp hx with eq | hi
      · have eqx : x = 59 := by omega
        change x ∈ S
        rw [eqx]
        exact middle
      · have hs := (mem_filter.mp hi).2
        have hr := (symm _ (inc hs)).mp hs
        change x ∈ S
        convert hr using 1; omega
    · rw [Nat.dist_comm, Nat.dist_eq_sub_of_le (by omega)] at hx
      rcases mem_insert.mp hx with eq | hi
      · omega
      · have hs := (mem_filter.mp hi).2
        change x ∈ S
        convert hs using 1; omega)
  omega

/-- With the published OEIS A003004 value at 115, the symmetric optimum at
    117 is at most 68. The companion finite-bounds file attains it. -/
theorem symmetric_upper_117 (published : Erdos142.r 5 115 = 67)
    (S : Finset ℕ) (inc : S ⊆ Icc 1 117) (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (refl : ∀ x ∈ Icc 1 117, (x ∈ S ↔ 118-x ∈ S)) : S.card ≤ 68 := by
  let T := S ∩ Icc 1 115
  have tcard : T.card ≤ Erdos142.r 5 115 := by
    apply le_csSup
    · refine ⟨115, ?_⟩
      rintro _ ⟨B,hB,_,rfl⟩
      exact (card_le_card hB).trans (by simp)
    · refine ⟨T, inter_subset_right, ?_, rfl⟩
      intro B hB ap
      exact free B (hB.trans (fun _ hx => (mem_inter.mp hx).1)) ap
  have outside : S \ T ⊆ Icc 116 117 := by
    intro x hx
    obtain ⟨xs, xt⟩ := mem_sdiff.mp hx
    have lim := mem_Icc.mp (inc xs)
    have nx : x ∉ Icc 1 115 := fun h => xt (mem_inter.mpr ⟨xs,h⟩)
    simp only [mem_Icc] at nx ⊢
    omega
  have slack : (S \ T).card ≤ 2 := (card_le_card outside).trans (by decide)
  have eq := card_sdiff_of_subset (show T ⊆ S from inter_subset_left)
  rw [published] at tcard
  have ne : S.card ≠ 69 := fun h => asymmetric_at_69 S inc free h refl
  omega

end Erdos142Symmetry
#print axioms Erdos142Symmetry.asymmetric_at_69

#print axioms Erdos142Symmetry.symmetric_upper_117
