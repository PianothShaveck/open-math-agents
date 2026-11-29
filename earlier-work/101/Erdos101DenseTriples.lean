import FormalConjectures.ErdosProblems.«101»

/-! Density of the tripartite collinear triple family in the Erdős 101 curve leaf. -/

open scoped Affine EuclideanGeometry
open Classical
open Finset

/-- A nonempty family of triples with injective first two coordinates and lower
bounds on its nonempty fibers has at least the product of the two lower bounds. -/
theorem dense_of_fiber_lower_bounds {A B C : Type*} [DecidableEq A] [DecidableEq B]
    (U : Finset (A × B × C)) (hne : U.Nonempty)
    (hpair : Set.InjOn (fun e : A × B × C => (e.1, e.2.1)) (U : Set (A × B × C)))
    (l r : ℝ)
    (hfirst : ∀ e ∈ U, l ≤ ((U.filter fun t : A × B × C => t.1 = e.1).card : ℝ))
    (hsecond : ∀ e ∈ U, r ≤ ((U.filter fun t : A × B × C => t.2.1 = e.2.1).card : ℝ))
    (hr : 0 ≤ r) : l * r ≤ (U.card : ℝ) := by
  let first := fun e : A × B × C => e.1
  let second := fun e : A × B × C => e.2.1
  let S := U.image second
  obtain ⟨e₀, he₀⟩ := hne
  let V := U.filter fun t => first t = first e₀
  have hinj : Set.InjOn second (V : Set (A × B × C)) := by
    intro x hx y hy hxy
    have hx' := mem_filter.mp (show x ∈ V from hx)
    have hy' := mem_filter.mp (show y ∈ V from hy)
    exact hpair hx'.1 hy'.1 (Prod.ext (hx'.2.trans hy'.2.symm) hxy)
  have hVS : (V.image second).card ≤ S.card :=
    card_le_card (image_subset_image (filter_subset _ _))
  have hls : l ≤ (S.card : ℝ) := by
    have hcard : (V.image second).card = V.card := card_image_of_injOn hinj
    rw [hcard] at hVS
    exact (hfirst e₀ he₀).trans (by exact_mod_cast hVS)
  have hsum : U.card = ∑ b ∈ S, (U.filter fun t => second t = b).card :=
    card_eq_sum_card_fiberwise fun _ he => mem_image_of_mem second he
  have hsum' : (U.card : ℝ) = ∑ b ∈ S, ((U.filter fun t => second t = b).card : ℝ) := by
    exact_mod_cast hsum
  calc
    l * r ≤ (S.card : ℝ) * r := mul_le_mul_of_nonneg_right hls hr
    _ = ∑ _b ∈ S, r := by simp
    _ ≤ ∑ b ∈ S, ((U.filter fun t => second t = b).card : ℝ) := by
      apply sum_le_sum
      intro b hb
      obtain ⟨e, he, rfl⟩ := mem_image.mp hb
      exact hsecond e he
    _ = U.card := hsum'.symm

/-- The minimum-degree assumption from the curve leaf implies
quadratic density of the chosen triples, with constant `τ^2`. -/
theorem dense_curve_leaf_triples
    (W₁ W₂ W₃ : Finset ℝ²) (τ : ℝ) (hτ : 0 ≤ τ)
    (h₁₂ : Disjoint W₁ W₂) (h₁₃ : Disjoint W₁ W₃) (h₂₃ : Disjoint W₂ W₃)
    (U : Finset (ℝ² × ℝ² × ℝ²)) (hne : U.Nonempty)
    (hmem : ∀ e ∈ U, e.1 ∈ W₁ ∧ e.2.1 ∈ W₂ ∧ e.2.2 ∈ W₃)
    (hline : Set.InjOn (fun e : ℝ² × ℝ² × ℝ² => line[ℝ, e.1, e.2.1])
      (U : Set (ℝ² × ℝ² × ℝ²)))
    (hdeg : ∀ e ∈ U, ∀ p ∈ ({e.1, e.2.1, e.2.2} : Finset ℝ²),
      τ * ((W₁ ∪ W₂ ∪ W₃).card : ℝ) ≤
        ((U.filter fun t => p = t.1 ∨ p = t.2.1 ∨ p = t.2.2).card : ℝ)) :
    τ ^ 2 * ((W₁ ∪ W₂ ∪ W₃).card : ℝ) ^ 2 ≤ (U.card : ℝ) := by
  let d := τ * ((W₁ ∪ W₂ ∪ W₃).card : ℝ)
  have hd : 0 ≤ d := mul_nonneg hτ (Nat.cast_nonneg _)
  have hpair : Set.InjOn (fun e : ℝ² × ℝ² × ℝ² => (e.1, e.2.1))
      (U : Set (ℝ² × ℝ² × ℝ²)) := by
    intro x hx y hy hxy
    exact hline hx hy (congrArg (fun p : ℝ² × ℝ² => line[ℝ, p.1, p.2]) hxy)
  have hf : ∀ e ∈ U, d ≤ ((U.filter fun t => t.1 = e.1).card : ℝ) := by
    intro e he
    have hfilter : (U.filter fun t => e.1 = t.1 ∨ e.1 = t.2.1 ∨ e.1 = t.2.2) =
        U.filter (fun t => t.1 = e.1) := by
      apply filter_congr
      intro t ht
      have h₂ : e.1 ≠ t.2.1 := fun h =>
        disjoint_left.mp h₁₂ (hmem e he).1 (h ▸ (hmem t ht).2.1)
      have h₃ : e.1 ≠ t.2.2 := fun h =>
        disjoint_left.mp h₁₃ (hmem e he).1 (h ▸ (hmem t ht).2.2)
      simp [h₂, h₃, eq_comm]
    simpa only [hfilter] using hdeg e he e.1 (mem_insert_self ..)
  have hs : ∀ e ∈ U, d ≤ ((U.filter fun t => t.2.1 = e.2.1).card : ℝ) := by
    intro e he
    have hfilter : (U.filter fun t => e.2.1 = t.1 ∨ e.2.1 = t.2.1 ∨ e.2.1 = t.2.2) =
        U.filter (fun t => t.2.1 = e.2.1) := by
      apply filter_congr
      intro t ht
      have h₁ : e.2.1 ≠ t.1 := fun h =>
        disjoint_left.mp h₁₂ (h.symm ▸ (hmem t ht).1) (hmem e he).2.1
      have h₃ : e.2.1 ≠ t.2.2 := fun h =>
        disjoint_left.mp h₂₃ (hmem e he).2.1 (h ▸ (hmem t ht).2.2)
      simp [h₁, h₃, eq_comm]
    simpa only [hfilter] using hdeg e he e.2.1 (by simp)
  calc
    τ ^ 2 * ((W₁ ∪ W₂ ∪ W₃).card : ℝ) ^ 2 = d * d := by dsimp [d]; ring
    _ ≤ U.card := dense_of_fiber_lower_bounds U hne hpair d d hf hs hd
