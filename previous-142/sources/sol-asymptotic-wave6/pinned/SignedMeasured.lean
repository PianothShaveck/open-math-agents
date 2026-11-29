module

public import NearProfileCells
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

@[expose] public section
namespace Erdos142WaveSix
open MeasureTheory Erdos142BlockCertificate
noncomputable section

private def strip (n : ℕ) (j : ℤ) : Set ℝ :=
  Set.Ioo ((j:ℝ)/n) (((j:ℝ)+1)/n)

private lemma strip_unique {n : ℕ} (hn : 0<n) {j k : ℤ} {x : ℝ}
    (hj : x ∈ strip n j) (hk : x ∈ strip n k) : j=k := by
  have h : (0:ℝ)<n := by exact_mod_cast hn
  have j₁ := (div_lt_iff₀ h).mp hj.1
  have j₂ := (lt_div_iff₀ h).mp hj.2
  have k₁ := (div_lt_iff₀ h).mp hk.1
  have k₂ := (lt_div_iff₀ h).mp hk.2
  have a : (j:ℝ)<k+1 := j₁.trans k₂
  have b : (k:ℝ)<j+1 := k₁.trans j₂
  have a' : j<k+1 := by exact_mod_cast a
  have b' : k<j+1 := by exact_mod_cast b
  omega

private lemma family_area {G : Geometry} {D E : ℕ} {I : Type} [Fintype I]
    (c : CellFamily G D E I) (hd : 0<D) (he : 0<E) :
    ∃ s : Set (ℝ × ℝ), MeasurableSet s ∧
      (volume.prod volume) s = ENNReal.ofReal ((Fintype.card I:ℝ)/((D:ℝ)*E)) ∧
      ∀ v ∈ s, ∃ u, G.mem v.1 v.2 u := by
  classical
  let box (i : I) := (strip D (c.coords i).1) ×ˢ (strip E (c.coords i).2)
  have meas (i : I) : MeasurableSet (box i) := measurableSet_Ioo.prod measurableSet_Ioo
  have disj : Pairwise (Function.onFun Disjoint box) := by
    intro i j hn
    apply Set.disjoint_left.mpr
    intro x hi hj
    exact hn (c.injective (Prod.ext (strip_unique hd hi.1 hj.1) (strip_unique he hi.2 hj.2)))
  refine ⟨⋃ i, box i,MeasurableSet.iUnion meas,?_,?_⟩
  · have interval (n : ℕ) (j : ℤ) :
        volume (strip n j) = ENNReal.ofReal (1/(n:ℝ)) := by
      rw [strip,Real.volume_Ioo]
      congr 1
      ring
    have one (i : I) : (volume.prod volume) (box i) =
        ENNReal.ofReal (1/((D:ℝ)*E)) := by
      dsimp only [box]
      rw [Measure.prod_prod,interval,interval,← ENNReal.ofReal_mul (by positivity)]
      congr 1
      ring
    rw [measure_iUnion disj meas,tsum_fintype]
    simp only [one,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
    rw [← ENNReal.ofReal_natCast,← ENNReal.ofReal_mul (by positivity)]
    congr 1
    ring
  · intro x hx
    obtain ⟨i,hi⟩ := Set.mem_iUnion.mp hx
    exact c.mem i x.1 x.2 hi.1.1 hi.1.2 hi.2.1 hi.2.2

/-- A measurable torus block in the fundamental chart, with precisely the
prescribed area. Every point lies in the positive-gap signed geometry. -/
theorem signed_block_exact_area :
    ∃ B : Set (ℝ × ℝ), MeasurableSet B ∧
      (volume.prod volume) B = ENNReal.ofReal (579/1904) ∧
      ∀ x ∈ B, ∃ u, Near.signedGeometry.mem x.1 x.2 u := by
  obtain ⟨c,_,h⟩ := Near.exact_area_family
  obtain ⟨s,hs,ha,hm⟩ := family_area c (by decide) (by decide)
  refine ⟨s,hs,ha.trans ?_,hm⟩
  have cast_area (n d e : ℕ) (q : (n:ℚ)/((d:ℚ)*e)=579/1904) :
      (n:ℝ)/((d:ℝ)*e)=579/1904 := by
    have hh := congrArg (fun a : ℚ => (a:ℝ)) q
    push_cast at hh
    exact hh
  exact congrArg ENNReal.ofReal (cast_area (Fintype.card Near.CellIndex) 12352017505909265727760000000 640000000000 h)

/-- A fixed bounded function satisfying the squared-distance midpoint
inequality on the entire measured block, including modular midpoints. -/
theorem signed_block_bounded_potential :
    ∃ (B : Set (ℝ×ℝ)) (F : ℝ×ℝ → ℝ), MeasurableSet B ∧
      (volume.prod volume) B = ENNReal.ofReal (579/1904) ∧
      (∀ x ∈ B, 0 ≤ F x ∧ F x ≤ Near.heightCoeff+1) ∧
      ∀ x ∈ B, ∀ y ∈ B, ∀ z ∈ B, ∀ j k : ℤ,
        2*y.1=x.1+z.1+(k:ℝ) → x.2+z.2-2*y.2=(j:ℝ) →
        (x.1-z.1)^2+(x.2-z.2)^2 ≤ F x+F z-2*F y := by
  classical
  obtain ⟨B,hm,ha,h⟩ := signed_block_exact_area
  let u (x : ℝ×ℝ) := if hx : x ∈ B then (h x hx).choose else 0
  have hu (x : ℝ×ℝ) (hx : x∈B) : Near.signedGeometry.mem x.1 x.2 (u x) := by
    simpa only [u,dif_pos hx] using (h x hx).choose_spec
  exact ⟨B,fun x => layerPotential Near.heightCoeff x.1 (u x),hm,ha,
    fun x hx => Near.potential_bounds (hu x hx),
    fun x hx y hy z hz _ _ hs ht => Near.potential_gap (hu x hx) (hu y hy) (hu z hz) hs ht⟩

end
end Erdos142WaveSix

