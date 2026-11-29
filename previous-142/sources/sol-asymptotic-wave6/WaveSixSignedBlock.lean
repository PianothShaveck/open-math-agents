module

public import SignedContinuous
public import SignedMeasured
public import NearWideDensity
public import SignedProfileCount
public import GridDensity

@[expose] public section
namespace Erdos142WaveSix
open Erdos142BlockCertificate
noncomputable section

private def coords : CellIndex → ℤ × ℤ
  | Sum.inl ⟨i,t,k⟩ => ((i.val:ℤ)*1000000+1+t.val,-2*L i+k.val)
  | Sum.inr (Sum.inl ⟨i,t,k⟩) =>
      (((i.val:ℤ)+30464)*1000000+1+t.val,6823936-V i+k.val)
  | Sum.inr (Sum.inr ⟨i,t,k⟩) =>
      (((i.val:ℤ)+30464)*1000000+1+t.val,-6823936-M i+k.val)

private lemma disjoint_cols (i j k l : ℕ) (hi : i<25599) (hj : j<25599) (hl : l<negCols j) :
    6823936-V i+(k:ℤ) ≠ -6823936-M j+(l:ℤ) := by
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

private lemma micro_height (i : ℕ) (t : Fin 999998) {s : ℝ}
    (hl : ((i:ℝ)*1000000+1+t.val)/60928000000<s)
    (hr : s<((i:ℝ)*1000000+1+t.val+1)/60928000000) :
    Cell 60928 (1/30464000000) i s := by
  have ht : (t.val:ℝ)+1 ≤ 999998 := by exact_mod_cast t.isLt
  have h0 : (0:ℝ) ≤ t.val := by positivity
  constructor <;> linarith only [hl,hr,ht,h0]

private lemma cells_mem (e : CellIndex) (s a : ℝ)
    (hl : (coords e).1/(60928000000:ℝ)<s)
    (hr : s<((coords e).1+1)/(60928000000:ℝ))
    (al : (coords e).2/(27295744:ℝ)<a)
    (ar : a<((coords e).2+1)/(27295744:ℝ)) :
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
    refine ⟨a-1/2,Or.inr ⟨i,micro_height (30464+i.val) t ?_ ?_,Or.inl ?_⟩⟩
    · push_cast; linarith only [hl]
    · push_cast; linarith only [hr]
    · dsimp [widths]
      push_cast
      exact ⟨by linarith,by linarith,by ring⟩
  · have caps := high_nums i i.isLt
    have ku : (k.val:ℝ)+1 ≤ (M i:ℝ)+U i := by
      exact_mod_cast (show (k.val:ℤ)+1 ≤ M i+U i by unfold negCols at hk; omega)
    refine ⟨a,Or.inr ⟨i,micro_height (30464+i.val) t ?_ ?_,Or.inr ?_⟩⟩
    · push_cast; linarith only [hl]
    · push_cast; linarith only [hr]
    · dsimp [widths]
      push_cast
      exact ⟨by linarith,by linarith,rfl⟩

private def cells : CellFamily signedGeometry 60928000000 27295744 CellIndex where
  coords := coords
  injective := coords_injective
  mem := cells_mem

/-- Counted area of the finite family of disjoint open microrectangles. -/
theorem finite_area :
    (Fintype.card CellIndex:ℚ)/(60928000000*27295744) = 246931759635493/812048384000000 := by
  rw [cell_card]
  norm_num

theorem uniform_density :
    UniformDensity (3801/12500) 5568331776000000000003 60928000000000000 := by
  apply uniformDensity_of_cells cells (by decide) (by decide) 1000000 (by decide)
    (3801/12500) heightCoeff
  · rw [cell_card]
    norm_num
  · norm_num
  · change 6 ≤ (heightCoeff-2)*(1/30464000000:ℝ)^2
    norm_num
  · norm_num

/-- Distinct endpoints of a prime-grid progression have a uniform, positive
finite gap for that grid. -/
theorem prime_grid_gap {p : ℕ} (_hp : 0<p) (C : Certificate p)
    {x y z : ZMod p × ZMod p} (hx : x∈C.block) (hy : y∈C.block) (hz : z∈C.block)
    (hne : x≠z) (hap : x+z=y+y) : 1/(p:ℝ)^2 ≤ C.F x+C.F z-2*C.F y := by
  let a := C.X z-C.X x
  let b := C.Y z-C.Y x
  have ne : a≠0 ∨ b≠0 := by
    by_contra! n
    have ax : C.X z=C.X x := sub_eq_zero.mp n.1
    have bx : C.Y z=C.Y x := sub_eq_zero.mp n.2
    exact hne (Prod.ext ((C.lift x hx).1.symm.trans (ax ▸ (C.lift z hz).1))
      ((C.lift x hx).2.symm.trans (bx ▸ (C.lift z hz).2)))
  have sq : 1 ≤ a^2+b^2 := by
    have H : 0<a^2+b^2 := by
      rcases ne with h|h
      · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero h) (sq_nonneg b)
      · exact add_pos_of_nonneg_of_pos (sq_nonneg a) (sq_pos_of_ne_zero h)
    omega
  have sq' : (1:ℝ) ≤ (a:ℝ)^2+(b:ℝ)^2 := by exact_mod_cast sq
  have h := div_le_div_of_nonneg_right sq' (sq_nonneg (p:ℝ))
  rw [add_div,← div_pow,← div_pow] at h
  exact h.trans (C.gap x hx y hy z hz hap)

end
end Erdos142WaveSix
