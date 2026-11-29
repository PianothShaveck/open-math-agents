import FormalConjectures.ErdosProblems.«101»
import Mathlib

/-! Quadratic anchor bound for the two-secant configuration in Erdős 101. -/

open Finset EuclideanGeometry
open scoped Classical

namespace AnchorGeometry

theorem capacity (T B : Finset ℝ²) (hBT : B ⊆ T)
    (cap : NonCollinearFor 5 (T : Set ℝ²))
    (hw : ∀ p ∈ T \ B, ∃ a ∈ B, ∃ b ∈ B, ∃ c ∈ B, ∃ d ∈ B,
      a ≠ b ∧ c ≠ d ∧ line[ℝ,a,b] ≠ line[ℝ,c,d] ∧
      p ∈ line[ℝ,a,b] ∧ p ∈ line[ℝ,c,d]) :
    (T \ B).card ≤ B.card.choose 2 := by
  classical
  let r := fun (p : ℝ²) (e : Finset ℝ²) => p ∈ affineSpan ℝ (e : Set ℝ²)
  have left (p) (hp : p ∈ T \ B) : 2 ≤ ((B.powersetCard 2).bipartiteAbove r p).card := by
    obtain ⟨a,ha,b,hb,c,hc,d,hd,hab,hcd,hl,hp1,hp2⟩ := hw p hp
    by_contra! h
    have pairmem (x y : ℝ²) (hx : x ∈ B) (hy : y ∈ B) (hxy : x ≠ y)
        (hm : p ∈ line[ℝ,x,y]) : ({x,y} : Finset ℝ²) ∈ (B.powersetCard 2).bipartiteAbove r p := by
      have hs : ({x,y} : Finset ℝ²) ⊆ B := by intro z hz; simp only [mem_insert, mem_singleton] at hz; rcases hz with rfl | rfl <;> assumption
      simpa [hs,Finset.bipartiteAbove,r,Finset.mem_powersetCard,hx,hy,hxy] using hm
    have he := Finset.card_le_one_iff.mp (show ((B.powersetCard 2).bipartiteAbove r p).card ≤ 1 by omega)
      (pairmem a b ha hb hab hp1) (pairmem c d hc hd hcd hp2)
    exact hl (by simpa using congrArg (fun e : Finset ℝ² => affineSpan ℝ (e : Set ℝ²)) he)
  have right (e) (he : e ∈ B.powersetCard 2) : ((T \ B).bipartiteBelow r e).card ≤ 2 := by
    obtain ⟨hsub,hcard⟩ := Finset.mem_powersetCard.mp he
    obtain ⟨a,b,hab,rfl⟩ := Finset.card_eq_two.mp hcard
    let L := line[ℝ,a,b]
    let F := (T \ B).bipartiteBelow r ({a,b} : Finset ℝ²)
    have hf (x) (hx : x ∈ F) : x ∈ T \ B ∧ x ∈ L := by
      simpa [F,Finset.bipartiteBelow,r,L] using hx
    have disj : Disjoint ({a,b} : Finset ℝ²) F := Finset.disjoint_left.mpr fun x hx h =>
      (Finset.mem_sdiff.mp (hf x h).1).2 (hsub hx)
    by_contra! hh
    have big : 5 ≤ (({a,b} : Finset ℝ²) ∪ F).card := by
      rw [Finset.card_union_of_disjoint disj, Finset.card_pair hab]
      change 2 < F.card at hh
      omega
    obtain ⟨U,hU,h5⟩ := Finset.exists_subset_card_eq big
    have onL : (U : Set ℝ²) ⊆ (L : Set ℝ²) := by
      intro x hx
      rcases Finset.mem_union.mp (hU hx) with h | h
      · rcases Finset.mem_insert.mp h with rfl | h
        · exact left_mem_affineSpan_pair ..
        · rw [Finset.mem_singleton.mp h]; exact right_mem_affineSpan_pair ..
      · exact (hf x h).2
    have subT : (U : Set ℝ²) ⊆ (T : Set ℝ²) := by
      intro x hx
      rcases Finset.mem_union.mp (hU hx) with h | h
      · exact hBT (hsub h)
      · exact (Finset.mem_sdiff.mp (hf x h).1).1
    apply cap _ subT U.finite_toSet (by simpa using h5)
    have hcol : Collinear ℝ (L : Set ℝ²) := by
      rw [collinear_iff_exists_forall_eq_smul_vadd]
      refine ⟨a,b -ᵥ a,fun x hx => ?_⟩
      obtain ⟨t,rfl⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp hx
      exact ⟨t, by simp [AffineMap.lineMap_apply]⟩
    exact hcol.subset onL
  have h := Finset.card_mul_le_card_mul r left right
  rw [Finset.card_powersetCard] at h
  omega

#print axioms capacity
theorem small_anchor_case (T B : Finset ℝ²) (hBT : B ⊆ T)
    (cap : NonCollinearFor 5 (T : Set ℝ²))
    (hw : ∀ p ∈ T \ B, ∃ a ∈ B, ∃ b ∈ B, ∃ c ∈ B, ∃ d ∈ B,
      a ≠ b ∧ c ≠ d ∧ line[ℝ,a,b] ≠ line[ℝ,c,d] ∧
      p ∈ line[ℝ,a,b] ∧ p ∈ line[ℝ,c,d]) (hsize : B.card ^ 2 ≤ T.card) : T.card ≤ 1 := by
  have hc := capacity T B hBT cap hw
  have ht := Finset.card_sdiff_add_card_eq_card hBT
  have hbin := Nat.choose_two_right B.card
  rw [hbin] at hc
  cases hb : B.card with
  | zero => rw [hb] at hc ht; norm_num only [Nat.zero_mul, Nat.zero_div] at hc; omega
  | succ k =>
    rw [hb] at hsize hc ht
    simp only [Nat.succ_sub_one] at hc
    have hm : 2 * (T \ B).card ≤ (k+1)*k := by omega
    nlinarith [Nat.zero_le (k*k)]

#print axioms small_anchor_case
end AnchorGeometry
