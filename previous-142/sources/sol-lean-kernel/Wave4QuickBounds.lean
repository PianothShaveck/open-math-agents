module

public import Wave3LargerBounds

@[expose] public section

/-! Interval and residue-class caps for 5-AP-free subsets of `[1,117]`. -/

namespace Erdos142Kernel

open Finset

local notation "r₅" => Set.IsAPOfLengthFree.maxCard 5

theorem r5_58_le_39 : r₅ 58 ≤ 39 := by
  apply r_le_of_card_le
  intro S inc free
  have hsub : S \ Icc 1 55 ⊆ Icc 56 58 := by
    intro x hx
    obtain ⟨hxS, hxW⟩ := mem_sdiff.mp hx
    have hin := mem_Icc.mp (inc hxS)
    simp only [mem_Icc] at hxW
    exact mem_Icc.mpr (by omega)
  have hd := card_le_card hsub
  have hw := card_inter_window_le_r S free 0 55
  have hsum := card_sdiff_add_card_inter S (Icc 1 55)
  simp only [Nat.zero_add] at hw
  rw [Nat.card_Icc] at hd
  have h55 := r5_55_le_36
  omega

theorem r5_59_le_40 : r₅ 59 ≤ 40 := by
  apply r_le_of_card_le
  intro S inc free
  exact (card_le_r_of_subset (n := 60) (fun x hx =>
    let ⟨lo, hi⟩ := mem_Icc.mp (inc hx)
    mem_Icc.mpr ⟨lo, hi.trans (by decide +kernel)⟩) free).trans r5_60_le_40

/-- Divide the zero-based indices in one residue class by the modulus. -/
private theorem card_residue_le_r (S : Finset ℕ) {N q r n : ℕ}
    (inc : S ⊆ Icc 1 N) (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (hq : 0 < q) (hwidth : N ≤ q * n + r) :
    (S.filter fun x => (x - 1) % q = r).card ≤ r₅ n := by
  let W := S.filter fun x => (x - 1) % q = r
  let T := W.image fun x => (x - 1) / q + 1
  have restore (x : ℕ) (hx : x ∈ W) : x = r + 1 + q * ((x - 1) / q) := by
    have ⟨hxS, hrem⟩ := mem_filter.mp hx
    have hlo := (mem_Icc.mp (inc hxS)).1
    have h := Nat.div_add_mod (x - 1) q
    rw [hrem] at h
    omega
  have size : T.card = W.card := by
    apply card_image_of_injOn
    intro x hx y hy eq
    have heq : (x - 1) / q = (y - 1) / q := by
      change (x - 1) / q + 1 = (y - 1) / q + 1 at eq
      omega
    rw [restore x hx, restore y hy, heq]
  have incT : T ⊆ Icc 1 n := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := mem_image.mp hy
    have hhi := (mem_Icc.mp (inc (mem_filter.mp hx).1)).2
    have hr := restore x hx
    have hquot : (x - 1) / q < n := by
      by_contra! hle
      have hmul := Nat.mul_le_mul_left q hle
      omega
    exact mem_Icc.mpr ⟨Nat.succ_pos _, Nat.succ_le_of_lt hquot⟩
  have freeT : (T : Set ℕ).IsAPOfLengthFree 5 := by
    apply free_of_no_five
    intro b d hd hall
    have hb := (mem_Icc.mp (incT (hall 0))).1
    change 1 ≤ b + 0 * d at hb
    simp only [zero_mul, add_zero] at hb
    apply five_forbidden S free (r + 1 + q * (b - 1)) (q * d) (Nat.mul_pos hq hd)
    intro j
    obtain ⟨x, hx, heq⟩ := mem_image.mp (hall j)
    have hindex : (x - 1) / q = b - 1 + (j : ℕ) * d := by omega
    have hx' := restore x hx
    rw [hindex, Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm q (j : ℕ),
      Nat.mul_assoc, ← Nat.add_assoc] at hx'
    rw [← hx']
    exact (mem_filter.mp hx).1
  exact size ▸ card_le_r_of_subset incT freeT

theorem even_117_card_le_39 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) : (S.filter fun x => x % 2 = 0).card ≤ 39 := by
  have h := (card_residue_le_r (q := 2) (r := 1) S inc free
    (by decide +kernel) (by decide +kernel)).trans r5_58_le_39
  have hf : (S.filter fun x => (x - 1) % 2 = 1) = S.filter (fun x => x % 2 = 0) := by
    ext x
    simp only [mem_filter]
    by_cases hx : x ∈ S
    · have hlo := (mem_Icc.mp (inc hx)).1
      simp only [hx, true_and]
      omega
    · simp [hx]
  rwa [hf] at h

theorem odd_117_card_le_40 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) : (S.filter fun x => x % 2 = 1).card ≤ 40 := by
  have h := (card_residue_le_r (q := 2) (r := 0) S inc free
    (by decide +kernel) (by decide +kernel)).trans r5_59_le_40
  have hf : (S.filter fun x => (x - 1) % 2 = 0) = S.filter (fun x => x % 2 = 1) := by
    ext x
    simp only [mem_filter]
    by_cases hx : x ∈ S
    · have hlo := (mem_Icc.mp (inc hx)).1
      simp only [hx, true_and]
      omega
    · simp [hx]
  rwa [hf] at h

/-- The caps in residue order `0,1,2,3,4` are `16,17,17,16,16`. -/
theorem mod5_117_card_le (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (r : ℕ) (hr : r < 5) :
    (S.filter fun x => x % 5 = r).card ≤ if r = 1 ∨ r = 2 then 17 else 16 := by
  let t := (r + 4) % 5
  have hf : (S.filter fun x => (x - 1) % 5 = t) = S.filter (fun x => x % 5 = r) := by
    ext x
    simp only [mem_filter]
    by_cases hx : x ∈ S
    · have hlo := (mem_Icc.mp (inc hx)).1
      simp only [hx, true_and]
      dsimp [t]
      omega
    · simp [hx]
  by_cases hc : r = 1 ∨ r = 2
  · rw [if_pos hc, ← hf]
    exact (card_residue_le_r (q := 5) S inc free (by decide +kernel)
      (show 117 ≤ 5 * 24 + t by omega)).trans r5_24_le_17
  · rw [if_neg hc, ← hf]
    apply (card_residue_le_r (q := 5) S inc free (by decide +kernel)
      (show 117 ≤ 5 * 23 + t by dsimp [t]; omega)).trans r5_23_le_16

end Erdos142Kernel

#print axioms Erdos142Kernel.r5_58_le_39
#print axioms Erdos142Kernel.r5_59_le_40
#print axioms Erdos142Kernel.even_117_card_le_39
#print axioms Erdos142Kernel.odd_117_card_le_40
#print axioms Erdos142Kernel.mod5_117_card_le
