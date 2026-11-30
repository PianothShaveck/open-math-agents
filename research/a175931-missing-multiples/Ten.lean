import Basis

/-! Ten recurrent residue classes, grouped by the Chinese remainder coordinates mod 5 and 7. -/
namespace SequenceBridge
open Finset

instance (s t : Finset (Fin 7)) : Decidable (Covers s t) := by
  unfold Covers
  infer_instance

private theorem size_four : ∀ s : Finset (Fin 7), s.card ≤ 3 → ¬ Covers s s := by
  decide +kernel

private theorem mixed_size (s t : Finset (Fin 7)) (hs : Covers s t) :
    7 ≤ s.card * t.card := by
  have eq : (s ×ˢ t).image (fun p => p.1+p.2) = univ := by
    apply Finset.eq_univ_of_forall
    intro c
    obtain ⟨a,ma,b,mb,e⟩ := hs c
    exact mem_image.mpr ⟨(a,b),mem_product.mpr ⟨ma,mb⟩,e⟩
  have bound := card_image_le (s:=s ×ˢ t) (f:=fun p => p.1+p.2)
  rw [eq,card_univ,Fintype.card_fin,card_product] at bound
  exact bound

theorem ten_recurrent_classes (h : Complete) :
    2 ≤ (row 0).card ∧ 4 ≤ (row 2).card ∧ 4 ≤ (row 3).card := by
  classical
  have ⟨two,mixed⟩ := row_constraints h (r:=2) (Or.inl rfl)
  have ⟨three,_⟩ := row_constraints h (r:=3) (Or.inr rfl)
  have small : (row 2).card < 7 := by
    have ne : (1 : Fin 7) ∉ row 2 := by
      intro mem
      obtain ⟨u,big,hc,_,_,eq⟩ := (mem_filter.mp mem).2
      have dvd : 7 ∣ 6*u+1 := by change u%7=1 at eq; omega
      have := (Nat.dvd_prime hc.2.2).mp dvd
      omega
    have neq : row 2 ≠ univ := fun eq => ne (eq ▸ mem_univ _)
    have lt := card_lt_card (ssubset_univ_iff.mpr neq)
    simpa using lt
  have mix := mixed_size _ _ mixed
  have zero : 2 ≤ (row 0).card := by
    by_contra! hz
    have le := Nat.mul_le_mul_right (row 2).card (show (row 0).card ≤ 1 by omega)
    simp only [one_mul] at le
    omega
  exact ⟨zero,by by_contra! hh; exact size_four _ (by omega) two,
    by by_contra! hh; exact size_four _ (by omega) three⟩

/-- The bound ten cannot be raised using only admissibility modulo 35 and the sumset property. -/
theorem ten_attainable_modulo_35 :
    ∃ s : Finset (Fin 35), s.card=10 ∧
      (∀ a ∈ s, (a.val%5=0 ∨ a.val%5=2 ∨ a.val%5=3) ∧ a.val%7≠1 ∧ a.val%7≠6) ∧
      (∀ c : Fin 35, ∃ a ∈ s, ∃ b ∈ s, a+b=c) := by
  refine ⟨{0,2,3,10,12,17,18,23,32,33},?_⟩
  decide +kernel

end SequenceBridge
#print axioms SequenceBridge.ten_recurrent_classes
#print axioms SequenceBridge.ten_attainable_modulo_35
