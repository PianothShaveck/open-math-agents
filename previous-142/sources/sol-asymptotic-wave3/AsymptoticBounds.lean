module

public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public meta import Mathlib.Tactic.Linarith
public meta import Mathlib.Tactic.NormNum
public meta import Mathlib.Tactic.Ring

@[expose] public section

/-!
# Torus blocks for Erdős Problem 142

The affine block is written in units of 1/30 and the quadratic blocks in units of 1/4.
-/

namespace Erdos142Asymptotic

def AffineBlock (x : ℝ) : Prop :=
  (7 ≤ x ∧ x < 15) ∨ (19 ≤ x ∧ x < 29)

noncomputable def affineResidue (x : ℝ) : ℝ :=
  if x < 15 then x else x - 15

noncomputable def fiveGap (x₀ x₂ x₄ : ℝ) : ℝ :=
  affineResidue x₀ ^ 2 + affineResidue x₄ ^ 2 - 2 * affineResidue x₂ ^ 2

def EqualSteps (z₀ z₁ z₂ z₃ z₄ v : ℝ) : Prop :=
  z₁ - z₀ = v ∧ z₂ - z₁ = v ∧ z₃ - z₂ = v ∧ z₄ - z₃ = v

def AffineConclusion (x₀ x₁ x₂ x₃ x₄ : ℝ) : Prop :=
  31 ≤ fiveGap x₀ x₂ x₄ ∨
    ∃ v, EqualSteps (affineResidue x₀) (affineResidue x₁) (affineResidue x₂)
      (affineResidue x₃) (affineResidue x₄) v ∧ fiveGap x₀ x₂ x₄ = 8 * v ^ 2

private lemma affineBlock_bounds {x : ℝ} (hx : AffineBlock x) :
    7 ≤ x ∧ x < 29 := by
  rcases hx with ⟨h₀, h₁⟩ | ⟨h₀, h₁⟩ <;> constructor <;> linarith

private lemma affine_same_steps {x₀ x₁ x₂ x₃ x₄ v : ℝ}
    (h : EqualSteps (affineResidue x₀) (affineResidue x₁) (affineResidue x₂)
      (affineResidue x₃) (affineResidue x₄) v) :
    AffineConclusion x₀ x₁ x₂ x₃ x₄ := by
  right
  refine ⟨v, h, ?_⟩
  rcases h with ⟨h₁, h₂, h₃, h₄⟩
  have hmid : affineResidue x₀ = affineResidue x₂ - 2 * v := by linarith
  have hend : affineResidue x₄ = affineResidue x₂ + 2 * v := by linarith
  unfold fiveGap
  rw [hmid, hend]
  ring

private lemma affine_crossing_gap {x₀ x₁ x₂ x₄ : ℝ}
    (h₀ : x₀ < 15) (h₁ : x₁ < 15) (h₂ : 19 ≤ x₂)
    (_h₄ : 19 ≤ x₄) (h₄' : x₄ < 29)
    (hmid : x₀ + x₄ = 2 * x₂) (hinterp : 2 * x₁ + x₄ = 3 * x₂) :
    31 ≤ fiveGap x₀ x₂ x₄ := by
  have hlo : 9 ≤ x₀ := by linarith
  have hhi : x₂ - 15 ≤ 5 := by linarith
  have hsq₀ : 81 ≤ x₀ ^ 2 := by
    have hmul : 0 ≤ (x₀ - 9) * (x₀ + 9) := mul_nonneg (by linarith) (by linarith)
    nlinarith
  have hsq₂ : (x₂ - 15) ^ 2 ≤ 25 := by
    have hmul : 0 ≤ (5 - (x₂ - 15)) * (5 + (x₂ - 15)) :=
      mul_nonneg (by linarith) (by linarith)
    nlinarith
  have h₂' : ¬ x₂ < 15 := by linarith
  have h₄'' : ¬ x₄ < 15 := by linarith
  simp only [fiveGap, affineResidue, if_pos h₀, if_neg h₂', if_neg h₄'']
  linarith [sq_nonneg (x₄ - 15)]

private lemma unwrapped_five {x₀ x₁ x₂ x₃ x₄ d : ℝ}
    (hd : 0 ≤ d) (hsteps : EqualSteps x₀ x₁ x₂ x₃ x₄ d)
    (h₀ : AffineBlock x₀) (h₁ : AffineBlock x₁) (h₂ : AffineBlock x₂)
    (h₃ : AffineBlock x₃) (h₄ : AffineBlock x₄) :
    AffineConclusion x₀ x₁ x₂ x₃ x₄ := by
  rcases hsteps with ⟨e₁, e₂, e₃, e₄⟩
  unfold AffineBlock at h₀ h₁ h₂ h₃ h₄
  rcases h₀ with ⟨l₀, u₀⟩ | ⟨l₀, u₀⟩ <;>
    rcases h₁ with ⟨l₁, u₁⟩ | ⟨l₁, u₁⟩ <;>
    rcases h₂ with ⟨l₂, u₂⟩ | ⟨l₂, u₂⟩ <;>
    rcases h₃ with ⟨l₃, u₃⟩ | ⟨l₃, u₃⟩ <;>
    rcases h₄ with ⟨l₄, u₄⟩ | ⟨l₄, u₄⟩ <;>
    try (exfalso; linarith)
  · apply affine_same_steps (v := d)
    simpa only [EqualSteps, affineResidue, if_pos u₀, if_pos u₁,
      if_pos u₂, if_pos u₃, if_pos u₄] using And.intro e₁ ⟨e₂, e₃, e₄⟩
  · exact Or.inl (affine_crossing_gap u₀ u₁ l₂ l₄ u₄ (by linarith) (by linarith))
  · apply affine_same_steps (v := d)
    have below (x : ℝ) (hx : 19 ≤ x) : ¬ x < 15 := by linarith
    simp only [EqualSteps, affineResidue, if_neg (below _ l₀), if_neg (below _ l₁),
      if_neg (below _ l₂), if_neg (below _ l₃), if_neg (below _ l₄)]
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩

private def ReducedStep (d x y : ℝ) : Prop :=
  y - x = d ∨ y - x = d - 30

private lemma small_step {d x y : ℝ} (hd : d ≤ 8) (hx : AffineBlock x)
    (hy : AffineBlock y) (hs : ReducedStep d x y) : y - x = d := by
  have ⟨_, hxu⟩ := affineBlock_bounds hx
  have ⟨hyl, _⟩ := affineBlock_bounds hy
  rcases hs with h | h
  · exact h
  · exfalso
    linarith

private lemma medium_step {d x y z : ℝ} (hd : 8 < d) (hd' : d ≤ 10)
    (hx : AffineBlock x) (hy : AffineBlock y) (hz : AffineBlock z)
    (hxy : ReducedStep d x y) (hyz : ReducedStep d y z) :
    y - x = d := by
  rcases hxy with hxy | hxy
  · exact hxy
  exfalso
  have ⟨_, hxu⟩ := affineBlock_bounds hx
  have ⟨hyl, _⟩ := affineBlock_bounds hy
  have ⟨hzl, _⟩ := affineBlock_bounds hz
  have hyu : y < 9 := by linarith
  rcases hyz with hyz | hyz
  · have hzu : 19 ≤ z := by
      rcases hz with ⟨_, hu⟩ | ⟨hl, _⟩
      · linarith
      · exact hl
    linarith
  · linarith

private lemma large_step {d x y : ℝ} (hd : 10 < d) (hd' : d ≤ 15)
    (hx : AffineBlock x) (hy : AffineBlock y) (hs : ReducedStep d x y) :
    affineResidue y - affineResidue x = d - 15 := by
  rcases hx with ⟨hxl, hxu⟩ | ⟨hxl, hxu⟩ <;>
    rcases hy with ⟨hyl, hyu⟩ | ⟨hyl, hyu⟩ <;>
    rcases hs with hs | hs <;> try (exfalso; linarith)
  · have notLow : ¬ y < 15 := by linarith
    simp only [affineResidue, if_pos hxu, if_neg notLow]
    linarith
  · have notLow : ¬ x < 15 := by linarith
    simp only [affineResidue, if_pos hyu, if_neg notLow]
    linarith

private lemma affine_positive_direction {x₀ x₁ x₂ x₃ x₄ d : ℝ}
    (hd₀ : 0 ≤ d) (hd₁ : d ≤ 15)
    (h₀ : AffineBlock x₀) (h₁ : AffineBlock x₁) (h₂ : AffineBlock x₂)
    (h₃ : AffineBlock x₃) (h₄ : AffineBlock x₄)
    (s₀ : ReducedStep d x₀ x₁) (s₁ : ReducedStep d x₁ x₂)
    (s₂ : ReducedStep d x₂ x₃) (s₃ : ReducedStep d x₃ x₄) :
    AffineConclusion x₀ x₁ x₂ x₃ x₄ := by
  by_cases hsmall : d ≤ 8
  · exact unwrapped_five hd₀ ⟨small_step hsmall h₀ h₁ s₀, small_step hsmall h₁ h₂ s₁,
      small_step hsmall h₂ h₃ s₂, small_step hsmall h₃ h₄ s₃⟩ h₀ h₁ h₂ h₃ h₄
  by_cases hmedium : d ≤ 10
  · have hlt : 8 < d := lt_of_not_ge hsmall
    have hd₁' := medium_step hlt hmedium h₀ h₁ h₂ s₀ s₁
    have hd₂' := medium_step hlt hmedium h₁ h₂ h₃ s₁ s₂
    have hd₃' := medium_step hlt hmedium h₂ h₃ h₄ s₂ s₃
    have ⟨hl, _⟩ := affineBlock_bounds h₀
    have ⟨_, hu⟩ := affineBlock_bounds h₃
    exfalso
    linarith
  have hlt : 10 < d := lt_of_not_ge hmedium
  exact affine_same_steps
    ⟨large_step hlt hd₁ h₀ h₁ s₀, large_step hlt hd₁ h₁ h₂ s₁,
      large_step hlt hd₁ h₂ h₃ s₂, large_step hlt hd₁ h₃ h₄ s₃⟩

def ModStep (d x y : ℝ) : Prop :=
  ∃ n : ℤ, y - x = d + 30 * (n : ℝ)

private lemma reduced_of_modStep {d x y : ℝ} (hlo : 0 ≤ d) (hhi : d ≤ 15)
    (hx : AffineBlock x) (hy : AffineBlock y) (hs : ModStep d x y) :
    ReducedStep d x y := by
  obtain ⟨n, hn⟩ := hs
  have ⟨hxl, hxu⟩ := affineBlock_bounds hx
  have ⟨hyl, hyu⟩ := affineBlock_bounds hy
  have hn₀ : (-2 : ℝ) < n := by linarith
  have hn₁ : (n : ℝ) < 1 := by linarith
  have hn₀' : (-2 : ℤ) < n := by exact_mod_cast hn₀
  have hn₁' : n < 1 := by exact_mod_cast hn₁
  have cases : n = 0 ∨ n = -1 := by omega
  rcases cases with rfl | rfl
  · left
    simpa using hn
  · right
    push_cast at hn
    linarith

/-- Every five-term torus AP in the affine block has a fixed square-potential gap
or its doubled residues form a real AP. The period in these coordinates is 30. -/
theorem affine_five_potential {x₀ x₁ x₂ x₃ x₄ d : ℝ}
    (h₀ : AffineBlock x₀) (h₁ : AffineBlock x₁) (h₂ : AffineBlock x₂)
    (h₃ : AffineBlock x₃) (h₄ : AffineBlock x₄)
    (s₀ : ModStep d x₀ x₁) (s₁ : ModStep d x₁ x₂)
    (s₂ : ModStep d x₂ x₃) (s₃ : ModStep d x₃ x₄) :
    AffineConclusion x₀ x₁ x₂ x₃ x₄ := by
  let p := 30 * Int.fract (d / 30)
  have hp₀ : 0 ≤ p := mul_nonneg (by norm_num) (Int.fract_nonneg _)
  have hp₁ : p < 30 := by linarith [Int.fract_lt_one (d / 30)]
  have hp : d = p + 30 * (⌊d / 30⌋ : ℝ) := by
    dsimp [p]
    linarith [Int.fract_add_floor (d / 30)]
  have forward {x y : ℝ} (hs : ModStep d x y) : ModStep p x y := by
    obtain ⟨n, hn⟩ := hs
    refine ⟨⌊d / 30⌋ + n, ?_⟩
    push_cast
    linarith
  by_cases hshort : p ≤ 15
  · exact affine_positive_direction hp₀ hshort h₀ h₁ h₂ h₃ h₄
      (reduced_of_modStep hp₀ hshort h₀ h₁ (forward s₀))
      (reduced_of_modStep hp₀ hshort h₁ h₂ (forward s₁))
      (reduced_of_modStep hp₀ hshort h₂ h₃ (forward s₂))
      (reduced_of_modStep hp₀ hshort h₃ h₄ (forward s₃))
  have hrev₀ : 0 ≤ 30 - p := by linarith
  have hrev₁ : 30 - p ≤ 15 := by linarith
  have reverse {x y : ℝ} (hx : AffineBlock x) (hy : AffineBlock y)
      (hs : ModStep d x y) : ReducedStep (30 - p) y x := by
    obtain ⟨n, hn⟩ := forward hs
    apply reduced_of_modStep hrev₀ hrev₁ hy hx
    refine ⟨-n - 1, ?_⟩
    push_cast
    linarith
  rcases affine_positive_direction hrev₀ hrev₁ h₄ h₃ h₂ h₁ h₀
    (reverse h₃ h₄ s₃) (reverse h₂ h₃ s₂) (reverse h₁ h₂ s₁)
    (reverse h₀ h₁ s₀) with h | ⟨v, ⟨e₁, e₂, e₃, e₄⟩, _⟩
  · left
    unfold fiveGap at h ⊢
    linarith
  · exact affine_same_steps (v := -v) ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- In the original period-one coordinates this is the doubled fractional part. -/
theorem affineResidue_eq_fract {x : ℝ} (hx : AffineBlock x) :
    affineResidue x = 15 * Int.fract (x / 15) := by
  rcases hx with ⟨hl, hu⟩ | ⟨hl, hu⟩
  · rw [affineResidue, if_pos hu, Int.fract_eq_self.mpr ⟨by linarith, by linarith⟩]
    ring
  · have h : ¬ x < 15 := by linarith
    rw [affineResidue, if_neg h]
    have heq : x / 15 = (x - 15) / 15 + 1 := by ring
    rw [heq, Int.fract_add_one, Int.fract_eq_self.mpr ⟨by linarith, by linarith⟩]
    ring

#print axioms affine_five_potential
#print axioms affineResidue_eq_fract

end Erdos142Asymptotic
