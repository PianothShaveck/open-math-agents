module

public import FormalConjecturesForMathlib.Combinatorics.AP.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.NormNum

@[expose] public section

/-! Window bounds and endpoint reductions for the search on `[1, 117]`. -/

namespace Erdos142Kernel

open Finset

local notation "r₅" => Set.IsAPOfLengthFree.maxCard 5

theorem five_forbidden (S : Finset ℕ) (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (a d : ℕ) (pos : 0 < d) : ¬ ∀ j : Fin 5, a + (j : ℕ) * d ∈ S := by
  intro allfive
  let P := (range 5).image (fun j => a + j * d)
  have cardP : P.card = 5 := by
    have inj : Set.InjOn (fun j : ℕ => a + j * d) ↑(range 5) := by
      intro i _ j _ eq
      exact Nat.eq_of_mul_eq_mul_right pos (Nat.add_left_cancel eq)
    simpa [P] using card_image_of_injOn inj
  have included : (P : Set ℕ) ⊆ S := by
    intro x hx
    obtain ⟨j, hj, rfl⟩ := mem_image.mp hx
    exact allfive ⟨j, mem_range.mp hj⟩
  have absurd := free P included (by
    refine ⟨a, d, ?_, ?_⟩
    · simpa using congrArg (fun n : ℕ => (n : ℕ∞)) cardP
    · ext x
      simp only [P, coe_image, Set.mem_image, mem_coe, mem_range, Set.mem_ofPred_eq, nsmul_eq_mul]
      constructor
      · rintro ⟨j, hj, rfl⟩
        exact ⟨j, by exact_mod_cast hj, rfl⟩
      · rintro ⟨j, hj, rfl⟩
        exact ⟨j, by exact_mod_cast hj, rfl⟩)
  norm_num at absurd

theorem free_of_no_five (S : Finset ℕ)
    (avoid : ∀ a d : ℕ, 0 < d → ¬ ∀ j : Fin 5, a + (j : ℕ) * d ∈ S) :
    (S : Set ℕ).IsAPOfLengthFree 5 := by
  rintro T sub ⟨a, d, cardT, shape⟩
  have mem (j : Fin 5) : a + (j : ℕ) * d ∈ S := by
    apply sub
    rw [shape]
    exact ⟨j, by exact_mod_cast j.isLt, by simp⟩
  have pos : d ≠ 0 := by
    rintro rfl
    have single : T = {a} := by
      rw [shape]
      ext x
      constructor
      · rintro ⟨i, _, rfl⟩
        simp
      · rintro rfl
        exact ⟨0, by decide, by simp⟩
    rw [single] at cardT
    norm_num at cardT
  exact (avoid a d (Nat.pos_of_ne_zero pos) mem).elim

theorem card_le_r_of_subset {n : ℕ} {S : Finset ℕ} (inc : S ⊆ Icc 1 n)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) : S.card ≤ r₅ n := by
  apply le_csSup
  · refine ⟨n, ?_⟩
    rintro _ ⟨T, hT, _, rfl⟩
    exact (card_le_card hT).trans (by simp)
  · exact ⟨S, inc, free, rfl⟩

theorem r_le_of_card_le {n b : ℕ}
    (bound : ∀ S : Finset ℕ, S ⊆ Icc 1 n → (S : Set ℕ).IsAPOfLengthFree 5 → S.card ≤ b) :
    r₅ n ≤ b := by
  apply csSup_le
  · refine ⟨0, ∅, empty_subset _, ?_, rfl⟩
    exact free_of_no_five ∅ (fun a d _ h => by simpa using h 0)
  · rintro _ ⟨S, inc, free, rfl⟩
    exact bound S inc free

/-- Any translate of a length-`n` window retains at most `r 5 n` points of a 5-AP-free set. -/
theorem card_inter_window_le_r (S : Finset ℕ) (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (a n : ℕ) : (S ∩ Icc (a + 1) (a + n)).card ≤ r₅ n := by
  let W := S ∩ Icc (a + 1) (a + n)
  have hW : ∀ x ∈ W, a < x ∧ x ≤ a + n := by
    intro x hx
    have := mem_Icc.mp (mem_inter.mp hx).2
    omega
  let T := W.image (fun x => x - a)
  have size : T.card = W.card :=
    card_image_of_injOn (fun x hx y hy eq => by
      have := hW x hx
      have := hW y hy
      omega)
  have inc : T ⊆ Icc 1 n := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hy
    have := hW x hx
    exact mem_Icc.mpr (by omega)
  have freeT : (T : Set ℕ).IsAPOfLengthFree 5 := by
    apply free_of_no_five T
    intro b d hd hall
    apply five_forbidden S free (a + b) d hd
    intro j
    obtain ⟨x, hx, heq⟩ := mem_image.mp (hall j)
    have hx' := hW x hx
    have : a + b + (j : ℕ) * d = x := by omega
    rw [this]
    exact (mem_inter.mp hx).1
  exact size ▸ card_le_r_of_subset inc freeT

/-- The complement of a length-`n` window contains at least the excess over its extremal bound. -/
theorem card_sdiff_window_ge (S : Finset ℕ) (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (a n : ℕ) : S.card - r₅ n ≤ (S \ Icc (a + 1) (a + n)).card := by
  have h := card_inter_window_le_r S free a n
  have hp := card_sdiff_add_card_inter S (Icc (a + 1) (a + n))
  omega

/-- If every point outside a window lies in `E` or `J`, charge at most `E.card` of them to `E`. -/
theorem card_inter_ge_of_window_cover (S E J : Finset ℕ)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (a n : ℕ)
    (cover : S \ Icc (a + 1) (a + n) ⊆ E ∪ (S ∩ J)) :
    S.card - (r₅ n + E.card) ≤ (S ∩ J).card := by
  have h := card_sdiff_window_ge S free a n
  have hc := (card_le_card cover).trans (card_union_le E (S ∩ J))
  omega

def mask116 : ℕ := 144380946132981240698012440882084830

def points (n mask : ℕ) : Finset ℕ :=
  (Icc 1 n).filter fun x => mask.testBit x

theorem free_of_mask (n mask : ℕ)
    (check : ∀ a : Fin (n + 1), ∀ d : Fin (n / 4 + 1), 0 < (d : ℕ) →
      ¬ ∀ i : Fin 5, mask.testBit ((a : ℕ) + (i : ℕ) * (d : ℕ)) = true) :
    ((points n mask : Finset ℕ) : Set ℕ).IsAPOfLengthFree 5 := by
  apply free_of_no_five
  intro a d hd hall
  have last := (mem_Icc.mp (filter_subset _ _ (hall 4))).2
  change a + 4 * d ≤ n at last
  exact check ⟨a, by omega⟩ ⟨d, by omega⟩ hd (fun i => (mem_filter.mp (hall i)).2)

/-- The independent 68-point witness in `[1, 116]`. -/
theorem witness_116 :
    ∃ S : Finset ℕ, S ⊆ Icc 1 116 ∧ (S : Set ℕ).IsAPOfLengthFree 5 ∧ S.card = 68 :=
  ⟨points 116 mask116, filter_subset _ _, free_of_mask 116 mask116 (by decide +kernel),
    by decide +kernel⟩

theorem r5_116_eq_68 (r115 : r₅ 115 = 67) : r₅ 116 = 68 := by
  apply le_antisymm
  · apply r_le_of_card_le
    intro S inc free
    have hw := card_inter_window_le_r S free 0 115
    have hp := card_sdiff_add_card_inter S (Icc 1 115)
    have hsub : S \ Icc 1 115 ⊆ {116} := by
      intro x hx
      have hx' := mem_sdiff.mp hx
      have hi := mem_Icc.mp (inc hx'.1)
      simp only [mem_singleton]
      have hW : ¬ x ∈ Icc 1 115 := hx'.2
      simp only [mem_Icc] at hW
      omega
    have hc := card_le_card hsub
    rw [card_singleton] at hc
    change (S ∩ Icc 1 115).card ≤ r₅ 115 at hw
    omega
  · obtain ⟨S, inc, free, size⟩ := witness_116
    exact size ▸ card_le_r_of_subset inc free

/-- A length-`m` window forces excess points to its left, except for positions 1 and 2. -/
private theorem left_window (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (a : ℕ) (ha : a ≤ 117) :
    S.card - (r₅ (117 - a) + 2) ≤ (S ∩ Icc 3 a).card := by
  have two : ({1, 2} : Finset ℕ).card = 2 := by decide
  rw [← two]
  refine card_inter_ge_of_window_cover S {1, 2} (Icc 3 a) free a (117 - a) ?_
  intro x hx
  have ⟨hS, hW⟩ := mem_sdiff.mp hx
  have hi := mem_Icc.mp (inc hS)
  simp only [mem_Icc] at hW
  simp only [mem_union, mem_insert, mem_singleton, mem_inter, mem_Icc, hS, true_and]
  omega

/-- An initial window forces excess points to its right, except for positions 116 and 117. -/
private theorem right_window (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (n : ℕ) :
    S.card - (r₅ n + 2) ≤ (S ∩ Icc (n + 1) 115).card := by
  have two : ({116, 117} : Finset ℕ).card = 2 := by decide
  rw [← two]
  refine card_inter_ge_of_window_cover S {116, 117} (Icc (n + 1) 115) free 0 n ?_
  intro x hx
  have ⟨hS, hW⟩ := mem_sdiff.mp hx
  have hi := mem_Icc.mp (inc hS)
  simp only [mem_Icc, Nat.zero_add] at hW
  simp only [mem_union, mem_insert, mem_singleton, mem_inter, mem_Icc, hS, true_and]
  omega

theorem endpoints_of_card_69 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (size : S.card = 69)
    (r115 : r₅ 115 = 67) : 1 ∈ S ∧ 2 ∈ S ∧ 116 ∈ S ∧ 117 ∈ S := by
  have r116 := r5_116_eq_68 r115
  have single {x a n : ℕ} (hgt : r₅ n < 69)
      (cover : (Icc 1 117 : Finset ℕ) \ Icc (a + 1) (a + n) ⊆ {x}) : x ∈ S := by
    have h := card_sdiff_window_ge S free a n
    have hpos : 0 < (S \ Icc (a + 1) (a + n)).card := by omega
    obtain ⟨y, hy⟩ := Finset.card_pos.mp hpos
    have heq := mem_singleton.mp (cover (mem_sdiff.mpr ⟨inc (mem_sdiff.mp hy).1, (mem_sdiff.mp hy).2⟩))
    exact heq ▸ (mem_sdiff.mp hy).1
  have pair {x y a : ℕ}
      (cover : (Icc 1 117 : Finset ℕ) \ Icc (a + 1) (a + 115) ⊆ {x, y}) : x ∈ S := by
    by_contra hx
    have h := card_sdiff_window_ge S free a 115
    have hsub : S \ Icc (a + 1) (a + 115) ⊆ {y} := by
      intro z hz
      have ⟨hzS, hzW⟩ := mem_sdiff.mp hz
      rcases mem_insert.mp (cover (mem_sdiff.mpr ⟨inc hzS, hzW⟩)) with rfl | hy
      · exact (hx hzS).elim
      · exact hy
    have hc := (card_le_card hsub).trans_eq (card_singleton y)
    omega
  exact ⟨single (a := 1) (by omega : r₅ 116 < 69) (by decide +kernel),
    pair (y := 1) (a := 2) (by decide +kernel),
    pair (y := 117) (a := 0) (by decide +kernel),
    single (a := 0) (by omega : r₅ 116 < 69) (by decide +kernel)⟩

theorem endpoint_windows_of_card_69 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (size : S.card = 69)
    (r112 : r₅ 112 = 66) (r108 : r₅ 108 = 65)
    (r104 : r₅ 104 = 64) :
    1 ≤ (S ∩ Icc 3 5).card ∧ 1 ≤ (S ∩ Icc 113 115).card ∧
    2 ≤ (S ∩ Icc 3 9).card ∧ 2 ≤ (S ∩ Icc 109 115).card ∧
    3 ≤ (S ∩ Icc 3 13).card ∧ 3 ≤ (S ∩ Icc 105 115).card := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simpa [size, r112] using left_window S inc free 5 (by decide)
  · simpa [size, r112] using right_window S inc free 112
  · simpa [size, r108] using left_window S inc free 9 (by decide)
  · simpa [size, r108] using right_window S inc free 108
  · simpa [size, r104] using left_window S inc free 13 (by decide)
  · simpa [size, r104] using right_window S inc free 104

end Erdos142Kernel

#print axioms Erdos142Kernel.card_inter_window_le_r
#print axioms Erdos142Kernel.card_sdiff_window_ge
#print axioms Erdos142Kernel.card_inter_ge_of_window_cover
#print axioms Erdos142Kernel.witness_116
#print axioms Erdos142Kernel.r5_116_eq_68
#print axioms Erdos142Kernel.endpoints_of_card_69
#print axioms Erdos142Kernel.endpoint_windows_of_card_69
