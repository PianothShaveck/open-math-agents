module

public import NearProfileCount
public import GridDensity

@[expose] public section
namespace Erdos142WaveSix.Near
open Erdos142BlockCertificate
noncomputable section

private def coords : CellIndex → ℤ × ℤ
  | Sum.inl ⟨i,t,k⟩ => ((i.val:ℤ)*308800437647731643194+218823865821597+t.val,-2*L i+k.val)
  | Sum.inr (Sum.inl ⟨i,t,k⟩) =>
      (((i.val:ℤ)+20000000)*308800437647731643194+218823865821597+t.val,160000000000-V i+k.val)
  | Sum.inr (Sum.inr ⟨i,t,k⟩) =>
      (((i.val:ℤ)+20000000)*308800437647731643194+218823865821597+t.val,-160000000000-M i+k.val)

private lemma disjoint_cols (i j k l : ℕ) (hi : i<16818287) (hj : j<16818287) (hl : l<negCols j) :
    160000000000-V i+(k:ℤ) ≠ -160000000000-M j+(l:ℤ) := by
  have hu := (high_nums j hj).2.1.2
  have hv := (high_nums i hi).2.2.1.2
  unfold negCols at hl
  omega

private lemma coords_injective : Function.Injective coords := by
  intro e f he
  rcases e with ⟨i,t,k⟩ | ⟨i,t,k⟩ | ⟨i,t,k⟩ <;>
    rcases f with ⟨i',t',k'⟩ | ⟨i',t',k'⟩ | ⟨i',t',k'⟩
  all_goals
    have hr := congrArg Prod.fst he
    have hc := congrArg Prod.snd he
    dsimp only [coords] at hr hc
    have hi := i.isLt
    have hi' := i'.isLt
    have ht := t.isLt
    have ht' := t'.isLt
    have hk := k.isLt
    have hk' := k'.isLt
  · have ii : i=i' := Fin.ext (by omega)
    subst i'
    have tt : t=t' := Fin.ext (by omega)
    subst t'
    have kk : k=k' := Fin.ext (by omega)
    subst k';rfl
  · omega
  · omega
  · omega
  · have ii : i=i' := Fin.ext (by omega)
    subst i'
    have tt : t=t' := Fin.ext (by omega)
    subst t'
    have kk : k=k' := Fin.ext (by omega)
    subst k';rfl
  · exact (disjoint_cols i i' k k' hi hi' hk' hc).elim
  · omega
  · exact (disjoint_cols i' i k' k hi' hi hk hc.symm).elim
  · have ii : i=i' := Fin.ext (by omega)
    subst i'
    have tt : t=t' := Fin.ext (by omega)
    subst t'
    have kk : k=k' := Fin.ext (by omega)
    subst k';rfl

private lemma micro_height (i : ℕ) (t : Fin 308800000000000000000) {s : ℝ}
    (hl : ((i:ℝ)*308800437647731643194+218823865821597+t.val)/12352017505909265727760000000<s)
    (hr : s<((i:ℝ)*308800437647731643194+218823865821597+t.val+1)/12352017505909265727760000000) :
    Cell 40000000 (218823865821597/6176008752954632863880000000) i s := by
  have ht : (t.val:ℝ)+1 ≤ 308800000000000000000 := by exact_mod_cast t.isLt
  have h0 : (0:ℝ) ≤ t.val := by positivity
  constructor <;> linarith only [hl,hr,ht,h0]

private lemma cells_mem (e : CellIndex) (s a : ℝ)
    (hl : (coords e).1/(12352017505909265727760000000:ℝ)<s)
    (hr : s<((coords e).1+1)/(12352017505909265727760000000:ℝ))
    (al : (coords e).2/(640000000000:ℝ)<a)
    (ar : a<((coords e).2+1)/(640000000000:ℝ)) :
    ∃ u, signedGeometry.mem s a u := by
  rcases e with ⟨i,t,k⟩ | ⟨i,t,k⟩ | ⟨i,t,k⟩
  all_goals
    dsimp only [coords] at hl hr al ar
    push_cast at hl hr al ar
    have hk := k.isLt
    have k0 : (0:ℝ) ≤ k.val := Nat.cast_nonneg _
  · have caps := low_nums i i.isLt
    have ku : (k.val:ℝ)+1 ≤ 2*((L i:ℝ)+W i) := by
      exact_mod_cast (show (k.val:ℤ)+1 ≤ 2*(L i+W i) by unfold lowerCols at hk; omega)
    refine ⟨a,Or.inl ⟨i,micro_height i t hl hr,?_,rfl⟩⟩
    dsimp [LowerArc,widths]
    push_cast
    constructor <;> linarith
  · have caps := high_nums i i.isLt
    have ku : (k.val:ℝ)+1 ≤ (P i:ℝ)+V i := by
      exact_mod_cast (show (k.val:ℤ)+1 ≤ P i+V i by unfold posCols at hk; omega)
    refine ⟨a-1/2,Or.inr ⟨i,micro_height (20000000+i.val) t ?_ ?_,Or.inl ?_⟩⟩
    · push_cast; linarith only [hl]
    · push_cast; linarith only [hr]
    · dsimp [widths]
      push_cast
      exact ⟨by linarith,by linarith,by ring⟩
  · have caps := high_nums i i.isLt
    have ku : (k.val:ℝ)+1 ≤ (M i:ℝ)+U i := by
      exact_mod_cast (show (k.val:ℤ)+1 ≤ M i+U i by unfold negCols at hk; omega)
    refine ⟨a,Or.inr ⟨i,micro_height (20000000+i.val) t ?_ ?_,Or.inr ?_⟩⟩
    · push_cast; linarith only [hl]
    · push_cast; linarith only [hr]
    · dsimp [widths]
      push_cast
      exact ⟨by linarith,by linarith,rfl⟩

private def cells : CellFamily signedGeometry 12352017505909265727760000000 640000000000 CellIndex where
  coords := coords
  injective := coords_injective
  mem := cells_mem

/-- Counted area of the finite family of disjoint open microrectangles. -/
theorem finite_area :
    (Fintype.card CellIndex:ℚ)/(12352017505909265727760000000*640000000000) = 579/1904 := by
  rw [cell_card]
  norm_num


/-- This many microrectangles of known widths lie in a single fixed geometry. -/
theorem exact_area_family : ∃ c : CellFamily signedGeometry 12352017505909265727760000000 640000000000 CellIndex,
    Function.Injective c.coords ∧
    (Fintype.card CellIndex:ℚ)/(12352017505909265727760000000*640000000000) = 579/1904 :=
  ⟨cells,cells.injective,finite_area⟩

end
end Erdos142WaveSix.Near
