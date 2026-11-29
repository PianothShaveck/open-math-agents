module

public import NearProfileCells
public import GridDensity

@[expose] public section
namespace Erdos142WaveSix.Near.Wide
open Erdos142WaveSix.Near
open Erdos142BlockCertificate
noncomputable section

private def geometry : Geometry := profileGeometry (d := 10000000) (K := 16818287) widths validWidths (by decide) (by decide)
  (54705966455399/1544002188238658215960000000) (by norm_num) (by norm_num)

private def coords : CellIndex → ℤ × ℤ
  | Sum.inl ⟨i,t,k⟩ => ((i.val:ℤ)*308800437647731643192+218823865821596+t.val,-2*L i+k.val)
  | Sum.inr (Sum.inl ⟨i,t,k⟩) =>
      (((i.val:ℤ)+20000000)*308800437647731643192+218823865821596+t.val,160000000000-V i+k.val)
  | Sum.inr (Sum.inr ⟨i,t,k⟩) =>
      (((i.val:ℤ)+20000000)*308800437647731643192+218823865821596+t.val,-160000000000-M i+k.val)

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
    (hl : ((i:ℝ)*308800437647731643192+218823865821596+t.val)/12352017505909265727680000000<s)
    (hr : s<((i:ℝ)*308800437647731643192+218823865821596+t.val+1)/12352017505909265727680000000) :
    Cell 40000000 (54705966455399/1544002188238658215960000000) i s := by
  have ht : (t.val:ℝ)+1 ≤ 308800000000000000000 := by exact_mod_cast t.isLt
  have h0 : (0:ℝ) ≤ t.val := by positivity
  constructor <;> linarith only [hl,hr,ht,h0]

private lemma cells_mem (e : CellIndex) (s a : ℝ)
    (hl : (coords e).1/(12352017505909265727680000000:ℝ)<s)
    (hr : s<((coords e).1+1)/(12352017505909265727680000000:ℝ))
    (al : (coords e).2/(640000000000:ℝ)<a)
    (ar : a<((coords e).2+1)/(640000000000:ℝ)) :
    ∃ u, geometry.mem s a u := by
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

private def cells : CellFamily geometry 12352017505909265727680000000 640000000000 CellIndex where
  coords := coords
  injective := coords_injective
  mem := cells_mem


theorem benchmark_uniform_density :
    UniformDensity (579/1904) 4779447370846479112296441125 15257233646628895739681477164080618117639680000000 := by
  apply uniformDensity_of_cells cells (by decide) (by decide) 1235201750590926572776 (by decide)
    (579/1904) 4779447370846479112296441124
  · rw [cell_card]
    norm_num
  · norm_num
  · change 6 ≤ (4779447370846479112296441124-2)*(54705966455399/1544002188238658215960000000:ℝ)^2
    norm_num
  · norm_num

end
end Erdos142WaveSix.Near.Wide
