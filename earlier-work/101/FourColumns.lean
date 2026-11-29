import OMAReductions.R_Erdos101_erdos_101_R6_H2_R2

/-! A grid of four parallel columns refutes the quartic sparsity hypothesis. -/

open EuclideanGeometry Finset MvPolynomial
noncomputable section
open scoped Classical

namespace Erdos101FourColumns

private def point (x y : ℝ) : ℝ² := WithLp.toLp 2 ![x, y]

private theorem point_injective : Function.Injective (fun p : ℝ × ℝ => point p.1 p.2) := by
  intro a b h
  exact Prod.ext
    (by simpa [point] using congrArg (fun p : ℝ² => p 0) h)
    (by simpa [point] using congrArg (fun p : ℝ² => p 1) h)

private def columnPoint (M : ℕ) (p : Fin 4 × Fin (4 * M)) : ℝ² :=
  point p.1.val p.2.val

private def vertex (M : ℕ) (p : Fin M × Fin M) : ℝ² :=
  point p.1.val (-(p.2.val : ℝ))

private theorem col_inj (M : ℕ) : Function.Injective (columnPoint M) := by
  intro a b h
  have e := point_injective (a₁ := ((a.1.val : ℝ), (a.2.val : ℝ)))
    (a₂ := ((b.1.val : ℝ), (b.2.val : ℝ))) h
  apply Prod.ext <;> apply Fin.ext
  · have h₀ : (a.1.val : ℝ) = b.1.val := congrArg Prod.fst e
    exact_mod_cast h₀
  · have h₁ : (a.2.val : ℝ) = b.2.val := congrArg Prod.snd e
    exact_mod_cast h₁

private theorem vert_inj (M : ℕ) : Function.Injective (vertex M) := by
  intro a b h
  have e := point_injective (a₁ := ((a.1.val : ℝ), -(a.2.val : ℝ)))
    (a₂ := ((b.1.val : ℝ), -(b.2.val : ℝ))) h
  apply Prod.ext <;> apply Fin.ext
  · have h₀ : (a.1.val : ℝ) = b.1.val := congrArg Prod.fst e
    exact_mod_cast h₀
  · have he : (a.2.val : ℝ) = b.2.val := neg_inj.mp (congrArg Prod.snd e)
    exact_mod_cast he

private def grid (M : ℕ) : Finset ℝ² := univ.image (columnPoint M)
private def vertices (M : ℕ) : Finset ℝ² := univ.image (vertex M)

private theorem grid_card (M : ℕ) : (grid M).card = 16 * M := by
  simp [grid, card_image_of_injective _ (col_inj M)]
  ring

private theorem vertex_card (M : ℕ) : (vertices M).card = M ^ 2 := by
  simp [vertices, card_image_of_injective _ (vert_inj M), pow_two]

private def incident (M : ℕ) (q : ℝ²) : Finset ℝ² :=
  (grid M).filter (fun a => q 1 = a 0 * q 0 - a 1)

private theorem incident_le (M : ℕ) (q : ℝ²) : (incident M q).card ≤ 4 := by
  let cols := (range 4).image (fun i : ℕ => (i : ℝ))
  have hcols : cols.card ≤ 4 := by simpa [cols] using
    (card_image_le (s := range 4) (f := fun i : ℕ => (i : ℝ)))
  have himage : (incident M q).image (fun a => a 0) ⊆ cols := by
    intro x hx
    obtain ⟨a, ha, rfl⟩ := mem_image.mp hx
    obtain ⟨p, _, rfl⟩ := mem_image.mp (mem_filter.mp ha).1
    exact mem_image.mpr ⟨p.1.val, mem_range.mpr p.1.isLt, by simp [columnPoint, point]⟩
  have hcount : ((incident M q).image (fun a => a 0)).card = (incident M q).card := by
    apply card_image_of_injOn
    intro a ha b hb hab
    apply OMA.R_Erdos101_erdos_101_R6_H2_R2.r2_coords_eq hab
    have ha' := (mem_filter.mp ha).2
    have hb' := (mem_filter.mp hb).2
    change a 0 = b 0 at hab
    rw [hab] at ha'
    linarith
  rw [← hcount]
  exact (card_le_card himage).trans hcols

private theorem incident_eq (M : ℕ) (q : ℝ²) (hq : q ∈ vertices M) :
    (incident M q).card = 4 := by
  obtain ⟨p, _, rfl⟩ := mem_image.mp hq
  let hit (i : Fin 4) := point i.val ((i.val * p.1.val + p.2.val : ℕ) : ℝ)
  have hi : Function.Injective hit := by
    intro i j he
    apply Fin.ext
    have he' : (i.val : ℝ) = j.val := by simpa [hit, point] using congrArg (fun p : ℝ² => p 0) he
    exact_mod_cast he'
  have hsub : (univ.image hit) ⊆ incident M (vertex M p) := by
    intro a ha
    obtain ⟨i, _, rfl⟩ := mem_image.mp ha
    have h1 := p.1.isLt
    have h2 := p.2.isLt
    have h3 := i.isLt
    have hmul : i.val * p.1.val ≤ 3 * p.1.val :=
      Nat.mul_le_mul_right _ (by omega)
    have hy : i.val * p.1.val + p.2.val < 4 * M := by omega
    apply mem_filter.mpr
    constructor
    · exact mem_image.mpr ⟨(i, ⟨_, hy⟩), mem_univ _, rfl⟩
    · simp [vertex, hit, point]
  have hcard := card_le_card hsub
  rw [card_image_of_injective _ hi] at hcard
  exact le_antisymm (incident_le M _) (by simpa using hcard)

private def gridPoly : MvPolynomial (Fin 2) ℝ :=
  X 0 * (X 0 - C 1) * (X 0 - C 2) * (X 0 - C 3)

private theorem gridPoly_degree : gridPoly.totalDegree = 4 := by
  have deg (r : ℝ) : ((X 0 - C r : MvPolynomial (Fin 2) ℝ)).totalDegree = 1 := by
    apply le_antisymm
    · simpa using (totalDegree_sub (X (0 : Fin 2)) (C r))
    · by_contra! h
      have hz : (X 0 - C r : MvPolynomial (Fin 2) ℝ).totalDegree = 0 := by omega
      have he := totalDegree_eq_zero_iff_eq_C.mp hz
      have he' := congrArg (coeff (Finsupp.single (0 : Fin 2) 1)) he
      simp [coeff_X, coeff_C, coeff_sub] at he'
  have ne (r : ℝ) : (X 0 - C r : MvPolynomial (Fin 2) ℝ) ≠ 0 := by
    intro e
    have := deg r
    rw [e, totalDegree_zero] at this
    omega
  have hx : (X (0 : Fin 2) : MvPolynomial (Fin 2) ℝ) ≠ 0 := X_ne_zero _
  unfold gridPoly
  rw [totalDegree_mul_of_isDomain (mul_ne_zero (mul_ne_zero hx (ne 1)) (ne 2)) (ne 3),
    totalDegree_mul_of_isDomain (mul_ne_zero hx (ne 1)) (ne 2),
    totalDegree_mul_of_isDomain hx (ne 1), totalDegree_X, deg, deg, deg]

private theorem gridPoly_zero (M : ℕ) (a : ℝ²) (ha : a ∈ grid M) :
    eval (fun i => a i) gridPoly = 0 := by
  obtain ⟨⟨x, y⟩, _, rfl⟩ := mem_image.mp ha
  fin_cases x <;> norm_num [gridPoly, columnPoint, point]

/-- Four parallel columns give a counterexample to the exact quartic sparsity step. -/
theorem quartic_sparsity_false : ¬ OMA.R_Erdos101_erdos_101_R6_H2_R2.H2 := by
  intro h
  obtain ⟨N, hN⟩ := h 4 (1 / 256) (by norm_num)
  let M := N + 1
  have hsize : N ≤ (grid M).card := by rw [grid_card]; dsimp [M]; omega
  have hne : gridPoly ≠ 0 := by
    intro e
    have := gridPoly_degree
    rw [e, totalDegree_zero] at this
    omega
  have impossible := hN (grid M) (vertices M) hsize (incident_le M) (incident_eq M)
    gridPoly hne gridPoly_degree.ge gridPoly_degree.le (gridPoly_zero M)
  rw [grid_card, vertex_card] at impossible
  push_cast at impossible
  nlinarith only [impossible]

end Erdos101FourColumns
#print axioms Erdos101FourColumns.quartic_sparsity_false
