import Counting
open Finset
open scoped Classical
namespace RiverBlocks

private def keep (n : ℕ) := decide (n<100 ∨ 9≤n%100)
private def reps := (range 1000).filter fun n => keep n

private theorem duplicates (i j : Fin 9) :
    F ((i.val+1)*100+j.val) = F ((i.val+1)*100+j.val-9) := by
  revert i j
  decide +kernel

private theorem image_le : (smallImages 1000).card ≤ 919 := by
  have incl : smallImages 1000 ⊆ reps.image F := by
    intro x h
    obtain ⟨n, hn, rfl⟩ := mem_image.mp h
    have lim := mem_range.mp hn
    by_cases ok : n<100 ∨ 9≤n%100
    · exact mem_image.mpr ⟨n, mem_filter.mpr ⟨hn, by simpa [keep] using ok⟩, rfl⟩
    · have hsmall : n%100<9 := by omega
      let i : Fin 9 := ⟨n/100-1, by omega⟩
      let j : Fin 9 := ⟨n%100,hsmall⟩
      have form : (i.val+1)*100+j.val=n := by dsimp [i,j]; omega
      have same := duplicates i j
      rw [form] at same
      refine mem_image.mpr ⟨n-9, mem_filter.mpr ⟨mem_range.mpr (by omega),?_⟩,same.symm⟩
      simp only [keep, decide_eq_true_eq]
      omega
  have bound := (card_le_card incl).trans (Finset.card_image_le)
  have size : reps.card=919 := by decide +kernel
  omega

theorem forbidden_exponents (K : ℕ) :
    81*K ≤ ((range (1000*K)).filter (fun a => ¬generated a)).card := by
  classical
  have cnt := attainable_count 3 K
  change _ ≤ K*(smallImages 1000).card at cnt
  have upper := cnt.trans (Nat.mul_le_mul_left K image_le)
  change ((range (1000*K)).filter generated).card ≤ K*919 at upper
  have parts := Finset.card_filter_add_card_filter_not (s:=range (1000*K)) (p:=generated)
  simp only [card_range] at parts
  omega

#print axioms forbidden_exponents
end RiverBlocks

