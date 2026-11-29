module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.Order.Floor.Ring
public meta import Mathlib.Tactic.FinCases
public meta import Mathlib.Tactic.Linarith
public meta import Mathlib.Tactic.NormNum
public meta import Mathlib.Tactic.Ring

@[expose] public section

/-!
# Seven-term quadratic blocks of densities 73/288 and 49/192

One alternating defect pattern is excluded by integer Farkas certificates.
For the other, the fourth difference of the squared residue has a fixed
positive gap. This is the condition for the terminal quadratic shell.
-/

namespace Erdos142QuadraticSeven

open Finset
open scoped BigOperators

/-- The representative after dilation by four. -/
noncomputable def res (x : ℝ) : ℝ := Int.fract (4 * x)

def lower (stronger : Bool) : ℤ := if stronger then 0 else 3

def upper (stronger : Bool) (b : ℕ) : ℤ :=
  if b = 0 then 48 else if b = 2 then (if stronger then 35 else 38)
  else if stronger then 32 else 36

/-- The four half-open sheet intervals, with endpoints in units of 1/144. -/
def QuadBlock (stronger : Bool) (x : ℝ) : Prop :=
  (lower stronger : ℝ) ≤ 144 * res x ∧ 144 * res x < (upper stronger (⌊4 * x⌋ % 4).toNat : ℝ)

abbrev QuadBlock73_288 := QuadBlock false
abbrev QuadBlock49_192 := QuadBlock true

def third (z : Fin 7 → ℝ) (j : Fin 4) : ℝ :=
  z ⟨j.val+3, by omega⟩ - 3 * z ⟨j.val+2, by omega⟩ +
    3 * z ⟨j.val+1, by omega⟩ - z ⟨j.val, by omega⟩

def IsQuadModOne7 (x : Fin 7 → ℝ) : Prop := ∀ j, ∃ h : ℤ, third x j = (h : ℝ)

noncomputable def fourth (z : Fin 7 → ℝ) : ℝ :=
  z 4 - 4 * z 3 + 6 * z 2 - 4 * z 1 + z 0

private lemma upper_le (stronger : Bool) (b : ℕ) : upper stronger b ≤ 48 := by
  cases stronger <;> by_cases h₀ : b = 0 <;> by_cases h₂ : b = 2 <;> simp [upper, h₀, h₂]

private lemma res_lt {stronger : Bool} (x : ℝ) (hx : QuadBlock stronger x) : res x < 1 / 3 := by
  have h : (upper stronger (⌊4 * x⌋ % 4).toNat : ℝ) ≤ 48 := by exact_mod_cast upper_le _ _
  linarith [hx.2]

/-- The same block lifts three-term affine progressions to real progressions. -/
theorem affine_lift_three (stronger : Bool) (x₀ x₁ x₂ : ℝ)
    (h₀ : QuadBlock stronger x₀) (h₁ : QuadBlock stronger x₁) (h₂ : QuadBlock stronger x₂)
    (h : ∃ m : ℤ, x₂ - 2 * x₁ + x₀ = (m : ℝ)) :
    res x₂ - 2 * res x₁ + res x₀ = 0 := by
  obtain ⟨m, hm⟩ := h
  let k : ℤ := 4*m - (⌊4*x₂⌋ - 2*⌊4*x₁⌋ + ⌊4*x₀⌋)
  have he : res x₂ - 2 * res x₁ + res x₀ = (k : ℝ) := by
    unfold res k
    push_cast
    linarith [Int.fract_add_floor (4*x₀), Int.fract_add_floor (4*x₁), Int.fract_add_floor (4*x₂)]
  have hlo : (-1 : ℝ) < (k : ℝ) := by
    linarith [res_lt x₁ h₁, show 0 ≤ res x₀ from Int.fract_nonneg _, show 0 ≤ res x₂ from Int.fract_nonneg _]
  have hhi : (k : ℝ) < 1 := by
    linarith [res_lt x₀ h₀, res_lt x₂ h₂, show 0 ≤ res x₁ from Int.fract_nonneg _]
  have hl : (-1 : ℤ) < k := by exact_mod_cast hlo
  have hu : k < 1 := by exact_mod_cast hhi
  have hk : k = 0 := by omega
  rw [he, hk]
  norm_num

private def step (b₂ b₁ b₀ : ℕ) (h : ℤ) : ℕ :=
  ((3 * (b₂ : ℤ) - 3 * (b₁ : ℤ) + (b₀ : ℤ) - h) % 4).toNat

private def sheets (b₀ b₁ b₂ : ℕ) : Fin 7 → ℕ :=
  let b₃ := step b₂ b₁ b₀ 1
  let b₄ := step b₃ b₂ b₁ (-1)
  let b₅ := step b₄ b₃ b₂ 1
  let b₆ := step b₅ b₄ b₃ (-1)
  fun
    | ⟨0, _⟩ => b₀
    | ⟨1, _⟩ => b₁
    | ⟨2, _⟩ => b₂
    | ⟨3, _⟩ => b₃
    | ⟨4, _⟩ => b₄
    | ⟨5, _⟩ => b₅
    | ⟨6, _⟩ => b₆

private def vec7 (a₀ a₁ a₂ a₃ a₄ a₅ a₆ : ℤ) : Fin 7 → ℤ
  | ⟨0, _⟩ => a₀
  | ⟨1, _⟩ => a₁
  | ⟨2, _⟩ => a₂
  | ⟨3, _⟩ => a₃
  | ⟨4, _⟩ => a₄
  | ⟨5, _⟩ => a₅
  | ⟨6, _⟩ => a₆

private def binom2 (j : Fin 7) : ℤ := (j.val * (j.val - 1) / 2 : ℕ)
private def offset : Fin 7 → ℤ := vec7 0 36 0 36 0 36 0
private def sum7 (f : Fin 7 → ℤ) : ℤ := f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6

private lemma sum7_eq (f : Fin 7 → ℤ) : sum7 f = ∑ i, f i := by
  simp [sum7, Fin.sum_univ_seven]

private def weightsOriginal : ℕ → Fin 7 → ℤ
  | 0 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 1 => vec7 (1) (0) (0) (-10) (15) (-6) (0)
  | 2 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 3 => vec7 (0) (-1) (0) (0) (10) (-15) (6)
  | 4 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 5 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 6 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 7 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 8 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 9 => vec7 (6) (-15) (10) (0) (0) (-1) (0)
  | 10 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 11 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 12 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 13 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 14 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 15 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 16 => vec7 (0) (-1) (0) (0) (10) (-15) (6)
  | 17 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 18 => vec7 (1) (0) (0) (-10) (15) (-6) (0)
  | 19 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 20 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 21 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 22 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 23 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 24 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 25 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 26 => vec7 (6) (-15) (10) (0) (0) (-1) (0)
  | 27 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 28 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 29 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 30 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 31 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 32 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 33 => vec7 (0) (-1) (0) (0) (10) (-15) (6)
  | 34 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 35 => vec7 (1) (0) (0) (-10) (15) (-6) (0)
  | 36 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 37 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 38 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 39 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 40 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 41 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 42 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 43 => vec7 (6) (-15) (10) (0) (0) (-1) (0)
  | 44 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 45 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 46 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 47 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 48 => vec7 (1) (0) (0) (-10) (15) (-6) (0)
  | 49 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 50 => vec7 (0) (-1) (0) (0) (10) (-15) (6)
  | 51 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 52 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 53 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 54 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 55 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 56 => vec7 (6) (-15) (10) (0) (0) (-1) (0)
  | 57 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 58 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 59 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 60 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 61 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 62 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 63 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | _ => vec7 0 0 0 0 0 0 0

private def weightsStronger : ℕ → Fin 7 → ℤ
  | 0 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 1 => vec7 (1) (0) (0) (-10) (15) (-6) (0)
  | 2 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 3 => vec7 (0) (-1) (0) (0) (10) (-15) (6)
  | 4 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 5 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 6 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 7 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 8 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 9 => vec7 (6) (-15) (10) (0) (0) (-1) (0)
  | 10 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 11 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 12 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 13 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 14 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 15 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 16 => vec7 (0) (-1) (0) (0) (10) (-15) (6)
  | 17 => vec7 (-1) (0) (6) (-8) (3) (0) (0)
  | 18 => vec7 (1) (0) (0) (-10) (15) (-6) (0)
  | 19 => vec7 (-1) (0) (6) (-8) (3) (0) (0)
  | 20 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 21 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 22 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 23 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 24 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 25 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 26 => vec7 (6) (-15) (10) (0) (0) (-1) (0)
  | 27 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 28 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 29 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 30 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 31 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 32 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 33 => vec7 (0) (-1) (0) (0) (10) (-15) (6)
  | 34 => vec7 (0) (-1) (3) (-3) (1) (0) (0)
  | 35 => vec7 (1) (0) (0) (-10) (15) (-6) (0)
  | 36 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 37 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 38 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 39 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 40 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 41 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 42 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 43 => vec7 (6) (-15) (10) (0) (0) (-1) (0)
  | 44 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 45 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 46 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 47 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 48 => vec7 (1) (0) (0) (-10) (15) (-6) (0)
  | 49 => vec7 (-1) (0) (6) (-8) (3) (0) (0)
  | 50 => vec7 (0) (-1) (0) (0) (10) (-15) (6)
  | 51 => vec7 (-1) (0) (6) (-8) (3) (0) (0)
  | 52 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 53 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 54 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 55 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 56 => vec7 (6) (-15) (10) (0) (0) (-1) (0)
  | 57 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 58 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 59 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 60 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 61 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 62 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | 63 => vec7 (1) (-3) (3) (-1) (0) (0) (0)
  | _ => vec7 0 0 0 0 0 0 0

private def weights (stronger : Bool) := if stronger then weightsStronger else weightsOriginal

private def threshold (stronger : Bool) (w : ℤ) (b : ℕ) : ℤ :=
  if w < 0 then upper stronger b else lower stronger

private def certOk (stronger : Bool) (n : Fin 64) : Bool :=
  let w := weights stronger n.val
  let b := sheets (n.val / 16) ((n.val / 4) % 4) (n.val % 4)
  (sum7 w == 0) &&
  (sum7 (fun j => j.val * w j) == 0) &&
  (sum7 (fun j => binom2 j * w j) == 0) &&
  ((List.finRange 7).any fun j => decide (w j < 0)) &&
  (0 ≤ sum7 (fun j => w j * (threshold stronger (w j) (b j) - offset j)))

private theorem certs_ok (stronger : Bool) : (List.finRange 64).all (certOk stronger) = true := by
  cases stronger <;> decide +kernel

private lemma farkas (stronger : Bool) (b : Fin 7 → ℕ) (w : Fin 7 → ℤ) (a₀ a₁ a₂ : ℝ)
    (z : Fin 7 → ℝ)
    (hlo : ∀ j, (lower stronger : ℝ) ≤ 144 * z j) (hhi : ∀ j, 144 * z j < (upper stronger (b j) : ℝ))
    (hp : ∀ j, 144 * z j - (offset j : ℝ) = a₀ + (j.val : ℝ) * a₁ + (binom2 j : ℝ) * a₂)
    (hm₀ : sum7 w = 0) (hm₁ : sum7 (fun j => j.val * w j) = 0)
    (hm₂ : sum7 (fun j => binom2 j * w j) = 0)
    (hneg : ∃ j, w j < 0)
    (hslack : 0 ≤ sum7 (fun j => w j * (threshold stronger (w j) (b j) - offset j))) : False := by
  simp only [sum7_eq] at hm₀ hm₁ hm₂ hslack
  have r₀ : ∑ j, (w j : ℝ) = 0 := by exact_mod_cast hm₀
  have r₁ : ∑ j, (j.val : ℝ) * (w j : ℝ) = 0 := by exact_mod_cast hm₁
  have r₂ : ∑ j, (binom2 j : ℝ) * (w j : ℝ) = 0 := by exact_mod_cast hm₂
  have hL : 0 ≤ ∑ j, (w j : ℝ) * ((threshold stronger (w j) (b j) : ℝ) - (offset j : ℝ)) := by
    exact_mod_cast hslack
  have hP : ∑ j, (w j : ℝ) * (144 * z j - (offset j : ℝ)) = 0 := by
    calc
      _ = ∑ j, (a₀ * (w j : ℝ) + a₁ * ((j.val : ℝ) * (w j : ℝ)) +
          a₂ * ((binom2 j : ℝ) * (w j : ℝ))) := by
        refine sum_congr rfl fun j _ => ?_
        rw [hp j]
        ring
      _ = 0 := by simp only [sum_add_distrib, ← mul_sum, r₀, r₁, r₂, mul_zero, add_zero]
  have hLT (j : Fin 7) (h : w j < 0) :
      (w j : ℝ) * ((threshold stronger (w j) (b j) : ℝ) - (offset j : ℝ)) <
        (w j : ℝ) * (144 * z j - (offset j : ℝ)) := by
    apply mul_lt_mul_of_neg_left _ (by exact_mod_cast h)
    simp only [threshold, if_pos h]
    linarith [hhi j]
  have hsum : (∑ j, (w j : ℝ) * ((threshold stronger (w j) (b j) : ℝ) - (offset j : ℝ))) <
      ∑ j, (w j : ℝ) * (144 * z j - (offset j : ℝ)) := by
    apply Finset.sum_lt_sum
    · intro j _
      by_cases h : w j < 0
      · exact (hLT j h).le
      · apply mul_le_mul_of_nonneg_left _ (by exact_mod_cast le_of_not_gt h)
        simp only [threshold, if_neg h]
        linarith [hlo j]
    · obtain ⟨j, hj⟩ := hneg
      exact ⟨j, mem_univ j, hLT j hj⟩
  linarith

private lemma positive_phase_impossible (stronger : Bool)
    (z : Fin 7 → ℝ) (b : Fin 7 → ℕ)
    (hb : ∀ j, b j < 4)
    (hlo : ∀ j, (lower stronger : ℝ) ≤ 144 * z j) (hhi : ∀ j, 144 * z j < (upper stronger (b j) : ℝ))
    (hd : ∀ j, third z j = (((-1 : ℤ) ^ j.val : ℤ) : ℝ))
    (hr : ∀ j : Fin 4, b ⟨j.val+3, by omega⟩ =
        step (b ⟨j.val+2, by omega⟩) (b ⟨j.val+1, by omega⟩) (b ⟨j.val, by omega⟩)
          ((-1 : ℤ)^j.val)) : False := by
  let a₀ : ℝ := 144 * z 0
  let a₁ : ℝ := 144 * (z 1 - z 0) - 36
  let a₂ : ℝ := 144 * (z 2 - 2 * z 1 + z 0) + 72
  have hp : ∀ j : Fin 7, 144 * z j - (offset j : ℝ) =
      a₀ + (j.val : ℝ) * a₁ + (binom2 j : ℝ) * a₂ := by
    have d₀ := hd 0
    have d₁ := hd 1
    have d₂ := hd 2
    have d₃ := hd 3
    norm_num [third] at d₀ d₁ d₂ d₃
    change z 3 - 3*z 2 + 3*z 1 - z 0 = 1 at d₀
    change z 4 - 3*z 3 + 3*z 2 - z 1 = -1 at d₁
    change z 5 - 3*z 4 + 3*z 3 - z 2 = 1 at d₂
    change z 6 - 3*z 5 + 3*z 4 - z 3 = -1 at d₃
    intro j
    match j with
    | ⟨0, h⟩ =>
      have hj : (⟨0, h⟩ : Fin 7) = 0 := Fin.ext rfl
      rw [hj]
      norm_num [a₀, a₁, a₂, binom2, offset, vec7]
    | ⟨1, h⟩ =>
      have hj : (⟨1, h⟩ : Fin 7) = 1 := Fin.ext rfl
      rw [hj]
      norm_num [a₀, a₁, a₂, binom2, offset, vec7]
      linarith
    | ⟨2, h⟩ =>
      have hj : (⟨2, h⟩ : Fin 7) = 2 := Fin.ext rfl
      rw [hj]
      norm_num [a₀, a₁, a₂, binom2, offset, vec7]
      linarith
    | ⟨3, h⟩ =>
      have hj : (⟨3, h⟩ : Fin 7) = 3 := Fin.ext rfl
      rw [hj]
      norm_num [a₀, a₁, a₂, binom2, offset, vec7]
      linarith
    | ⟨4, h⟩ =>
      have hj : (⟨4, h⟩ : Fin 7) = 4 := Fin.ext rfl
      rw [hj]
      norm_num [a₀, a₁, a₂, binom2, offset, vec7]
      linarith
    | ⟨5, h⟩ =>
      have hj : (⟨5, h⟩ : Fin 7) = 5 := Fin.ext rfl
      rw [hj]
      norm_num [a₀, a₁, a₂, binom2, offset, vec7]
      linarith
    | ⟨6, h⟩ =>
      have hj : (⟨6, h⟩ : Fin 7) = 6 := Fin.ext rfl
      rw [hj]
      norm_num [a₀, a₁, a₂, binom2, offset, vec7]
      linarith
  have hsheet (j : Fin 7) : b j = sheets (b 0) (b 1) (b 2) j := by
    have r₀ := hr 0
    have r₁ := hr 1
    have r₂ := hr 2
    have r₃ := hr 3
    change b 3 = step (b 2) (b 1) (b 0) 1 at r₀
    change b 4 = step (b 3) (b 2) (b 1) (-1) at r₁
    change b 5 = step (b 4) (b 3) (b 2) 1 at r₂
    change b 6 = step (b 5) (b 4) (b 3) (-1) at r₃
    match j with
    | ⟨0, _⟩ => rfl
    | ⟨1, _⟩ => rfl
    | ⟨2, _⟩ => rfl
    | ⟨3, _⟩ => exact r₀
    | ⟨4, _⟩ => rw [r₀] at r₁; exact r₁
    | ⟨5, _⟩ => rw [r₁, r₀] at r₂; exact r₂
    | ⟨6, _⟩ => rw [r₂, r₁, r₀] at r₃; exact r₃
  have hb₀ := hb 0
  have hb₁ := hb 1
  have hb₂ := hb 2
  let n : Fin 64 := ⟨16 * b 0 + 4 * b 1 + b 2, by omega⟩
  have h₀ : n.val / 16 = b 0 := by dsimp [n]; omega
  have h₁ : (n.val / 4) % 4 = b 1 := by dsimp [n]; omega
  have h₂ : n.val % 4 = b 2 := by dsimp [n]; omega
  have hc := List.all_eq_true.mp (certs_ok stronger) n (List.mem_finRange n)
  simp only [certOk, h₀, h₁, h₂, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
  obtain ⟨⟨⟨⟨hm₀, hm₁⟩, hm₂⟩, hn⟩, hslack⟩ := hc
  have hneg : ∃ j, weights stronger n.val j < 0 := by
    obtain ⟨j, _, hj⟩ := List.any_eq_true.mp hn
    exact ⟨j, of_decide_eq_true hj⟩
  apply farkas stronger b (weights stronger n.val) a₀ a₁ a₂ z hlo hhi hp hm₀ hm₁ hm₂ hneg
  have heq : (fun j => weights stronger n.val j *
      (threshold stronger (weights stronger n.val j) (b j) - offset j)) =
      (fun j => weights stronger n.val j *
        (threshold stronger (weights stronger n.val j) (sheets (b 0) (b 1) (b 2) j) - offset j)) := by
    funext j
    exact congrArg (fun s => weights stronger n.val j *
      (threshold stronger (weights stronger n.val j) s - offset j)) (hsheet j)
  rw [heq]
  exact hslack

private lemma fourth_on_quadratic (z : Fin 7 → ℝ) (h₀ : third z 0 = 0) (h₁ : third z 1 = 0) :
    fourth (fun j => (z j)^2) = 6 * (z 2 - 2*z 1 + z 0)^2 := by
  change z 3 - 3*z 2 + 3*z 1 - z 0 = 0 at h₀
  change z 4 - 3*z 3 + 3*z 2 - z 1 = 0 at h₁
  have e₃ : z 3 = 3*z 2 - 3*z 1 + z 0 := by linarith
  have e₄ : z 4 = 6*z 2 - 8*z 1 + 3*z 0 := by linarith
  dsimp [fourth]
  rw [e₃, e₄]
  ring

private lemma negative_phase_gap (z : Fin 7 → ℝ) (hz : ∀ j, 0 ≤ z j)
    (h₀ : third z 0 = -1) (h₁ : third z 1 = 1) :
    1 / 2 ≤ fourth (fun j => (z j)^2) := by
  change z 3 - 3*z 2 + 3*z 1 - z 0 = -1 at h₀
  change z 4 - 3*z 3 + 3*z 2 - z 1 = 1 at h₁
  let y (j : Fin 7) := z j - if j.val % 2 = 0 then 1/4 else 0
  have hy₀ : third y 0 = 0 := by
    change y 3 - 3*y 2 + 3*y 1 - y 0 = 0
    norm_num [y]
    linarith
  have hy₁ : third y 1 = 0 := by
    change y 4 - 3*y 3 + 3*y 2 - y 1 = 0
    norm_num [y]
    linarith
  have hP := fourth_on_quadratic y hy₀ hy₁
  have hidentity : fourth (fun j => (z j)^2) =
      fourth (fun j => (y j)^2) + (z 0 + 6*z 2 + z 4)/2 - 1/2 := by
    norm_num [fourth, y]
    ring
  rw [hidentity, hP]
  linarith [sq_nonneg (y 2 - 2*y 1 + y 0), hz 1, hz 3]

/-- Every seven-term modular quadratic in the block has a fourth-difference
gap of at least 1/2, or lifts to a real quadratic. -/
theorem quadratic_seven_potential (stronger : Bool) (x : Fin 7 → ℝ)
    (hS : ∀ i, QuadBlock stronger (x i)) (hq : IsQuadModOne7 x) :
    1 / 2 ≤ fourth (fun j => (res (x j))^2) ∨
      ((∀ j, third (fun i => res (x i)) j = 0) ∧
        fourth (fun j => (res (x j))^2) = 6 * (res (x 2) - 2 * res (x 1) + res (x 0))^2) := by
  let z : Fin 7 → ℝ := fun i => res (x i)
  let m : Fin 7 → ℤ := fun i => ⌊4 * x i⌋
  let b : Fin 7 → ℕ := fun i => (m i % 4).toNat
  have hm_eq : ∀ i : Fin 7, 4 * x i = (m i : ℝ) + z i := fun i => by
    dsimp [m, z, res]
    linarith [Int.fract_add_floor (4 * x i)]
  have hz_lo : ∀ i : Fin 7, 0 ≤ z i := fun i => Int.fract_nonneg (4 * x i)
  have hz_scaled_lo : ∀ i : Fin 7, (lower stronger : ℝ) ≤ 144 * z i := fun i => (hS i).1
  have hz_hi : ∀ i : Fin 7, 144 * z i < (upper stronger (b i) : ℝ) := fun i => (hS i).2
  have hz_lt13 : ∀ i : Fin 7, z i < 1 / 3 := fun i => res_lt (x i) (hS i)
  have hb_lt : ∀ i : Fin 7, b i < 4 := fun i => by
    dsimp [b]
    have h0 : 0 ≤ m i % 4 := Int.emod_nonneg _ (by norm_num)
    have h1 : m i % 4 < 4 := Int.emod_lt_of_pos _ (by norm_num)
    omega
  have hb_cast : ∀ i : Fin 7, (b i : ℤ) = m i % 4 := fun i => by
    dsimp [b]
    have h0 : 0 ≤ m i % 4 := Int.emod_nonneg _ (by norm_num)
    omega
  have hk_exists : ∀ j : Fin 4, ∃ k : ℤ,
      z ⟨j.1 + 3, by omega⟩ - 3 * z ⟨j.1 + 2, by omega⟩ +
        3 * z ⟨j.1 + 1, by omega⟩ - z ⟨j.1, by omega⟩ = (k : ℝ) ∧
      (4 ∣ (m ⟨j.1 + 3, by omega⟩ - 3 * m ⟨j.1 + 2, by omega⟩ +
        3 * m ⟨j.1 + 1, by omega⟩ - m ⟨j.1, by omega⟩ + k)) := by
    intro j
    obtain ⟨q, hq⟩ := hq j
    unfold third at hq
    refine ⟨4 * q - (m ⟨j.1 + 3, by omega⟩ - 3 * m ⟨j.1 + 2, by omega⟩ +
        3 * m ⟨j.1 + 1, by omega⟩ - m ⟨j.1, by omega⟩), ?_, ⟨q, by ring⟩⟩
    have e0 := hm_eq ⟨j.1, by omega⟩
    have e1 := hm_eq ⟨j.1 + 1, by omega⟩
    have e2 := hm_eq ⟨j.1 + 2, by omega⟩
    have e3 := hm_eq ⟨j.1 + 3, by omega⟩
    push_cast
    linarith
  choose k hk_eq hk_div using hk_exists
  have hk_bound : ∀ j : Fin 4, -1 ≤ k j ∧ k j ≤ 1 := fun j => by
    have hgt : (-2 : ℝ) < (k j : ℝ) := by
      rw [← hk_eq j]
      linarith [hz_lo ⟨j.1, by omega⟩, hz_lo ⟨j.1 + 1, by omega⟩,
        hz_lo ⟨j.1 + 2, by omega⟩, hz_lo ⟨j.1 + 3, by omega⟩,
        hz_lt13 ⟨j.1, by omega⟩, hz_lt13 ⟨j.1 + 1, by omega⟩,
        hz_lt13 ⟨j.1 + 2, by omega⟩, hz_lt13 ⟨j.1 + 3, by omega⟩]
    have hlt : (k j : ℝ) < 2 := by
      rw [← hk_eq j]
      linarith [hz_lo ⟨j.1, by omega⟩, hz_lo ⟨j.1 + 1, by omega⟩,
        hz_lo ⟨j.1 + 2, by omega⟩, hz_lo ⟨j.1 + 3, by omega⟩,
        hz_lt13 ⟨j.1, by omega⟩, hz_lt13 ⟨j.1 + 1, by omega⟩,
        hz_lt13 ⟨j.1 + 2, by omega⟩, hz_lt13 ⟨j.1 + 3, by omega⟩]
    have hgt' : (-2 : ℤ) < k j := by exact_mod_cast hgt
    have hlt' : k j < 2 := by exact_mod_cast hlt
    omega
  have hadj : ∀ j : Fin 3,
      -3 < 3 * k ⟨j.1, by omega⟩ + k ⟨j.1 + 1, by omega⟩ ∧
      3 * k ⟨j.1, by omega⟩ + k ⟨j.1 + 1, by omega⟩ < 3 ∧
      -3 < k ⟨j.1, by omega⟩ + 3 * k ⟨j.1 + 1, by omega⟩ ∧
      k ⟨j.1, by omega⟩ + 3 * k ⟨j.1 + 1, by omega⟩ < 3 := by
    intro j
    have e0 := hk_eq ⟨j.1, by omega⟩
    have e1 := hk_eq ⟨j.1 + 1, by omega⟩
    have l0 := hz_lo ⟨j.1, by omega⟩; have u0 := hz_lt13 ⟨j.1, by omega⟩
    have l1 := hz_lo ⟨j.1 + 1, by omega⟩; have u1 := hz_lt13 ⟨j.1 + 1, by omega⟩
    have l2 := hz_lo ⟨j.1 + 2, by omega⟩; have u2 := hz_lt13 ⟨j.1 + 2, by omega⟩
    have l3 := hz_lo ⟨j.1 + 3, by omega⟩; have u3 := hz_lt13 ⟨j.1 + 3, by omega⟩
    have l4 := hz_lo ⟨j.1 + 4, by omega⟩; have u4 := hz_lt13 ⟨j.1 + 4, by omega⟩
    have a1 : (-3 : ℝ) < ((3 * k ⟨j.1, by omega⟩ + k ⟨j.1 + 1, by omega⟩ : ℤ) : ℝ) := by
      push_cast; linarith
    have a2 : ((3 * k ⟨j.1, by omega⟩ + k ⟨j.1 + 1, by omega⟩ : ℤ) : ℝ) < 3 := by
      push_cast; linarith
    have a3 : (-3 : ℝ) < ((k ⟨j.1, by omega⟩ + 3 * k ⟨j.1 + 1, by omega⟩ : ℤ) : ℝ) := by
      push_cast; linarith
    have a4 : ((k ⟨j.1, by omega⟩ + 3 * k ⟨j.1 + 1, by omega⟩ : ℤ) : ℝ) < 3 := by
      push_cast; linarith
    exact ⟨by exact_mod_cast a1, by exact_mod_cast a2, by exact_mod_cast a3, by exact_mod_cast a4⟩
  have hb_rec_of : ∀ j : Fin 4,
      b ⟨j.1 + 3, by omega⟩ =
        ((3 * (b ⟨j.1 + 2, by omega⟩ : ℤ) - 3 * (b ⟨j.1 + 1, by omega⟩ : ℤ) +
          (b ⟨j.1, by omega⟩ : ℤ) - k j) % 4).toNat := by
    intro j
    obtain ⟨q, hq⟩ := hk_div j
    have c0 := hb_cast ⟨j.1, by omega⟩
    have c1 := hb_cast ⟨j.1 + 1, by omega⟩
    have c2 := hb_cast ⟨j.1 + 2, by omega⟩
    have c3 := hb_cast ⟨j.1 + 3, by omega⟩
    have hlt := hb_lt ⟨j.1 + 3, by omega⟩
    omega
  have hk_cases : (∀ j : Fin 4, k j = 0) ∨
      (∀ j : Fin 4, k j = (-1 : ℤ) ^ j.1) ∨
      (∀ j : Fin 4, k j = -((-1 : ℤ) ^ j.1)) := by
    have b0 := hk_bound 0; have b1 := hk_bound 1; have b2 := hk_bound 2
    have b3 := hk_bound 3
    have h01 := hadj 0; have h12 := hadj 1; have h23 := hadj 2
    change -3 < 3 * k 0 + k 1 ∧ 3 * k 0 + k 1 < 3 ∧ -3 < k 0 + 3 * k 1 ∧ k 0 + 3 * k 1 < 3 at h01
    change -3 < 3 * k 1 + k 2 ∧ 3 * k 1 + k 2 < 3 ∧ -3 < k 1 + 3 * k 2 ∧ k 1 + 3 * k 2 < 3 at h12
    change -3 < 3 * k 2 + k 3 ∧ 3 * k 2 + k 3 < 3 ∧ -3 < k 2 + 3 * k 3 ∧ k 2 + 3 * k 3 < 3 at h23
    change -1 ≤ k 0 ∧ k 0 ≤ 1 at b0
    change -1 ≤ k 1 ∧ k 1 ≤ 1 at b1
    change -1 ≤ k 2 ∧ k 2 ≤ 1 at b2
    change -1 ≤ k 3 ∧ k 3 ≤ 1 at b3
    by_cases hk0 : k 0 = 0
    · have e0 : k 0 = 0 := hk0
      have e1 : k 1 = 0 := by omega
      have e2 : k 2 = 0 := by omega
      have e3 : k 3 = 0 := by omega
      left
      intro j
      match j with
      | ⟨0, _⟩ => exact e0
      | ⟨1, _⟩ => exact e1
      | ⟨2, _⟩ => exact e2
      | ⟨3, _⟩ => exact e3
    · by_cases hk0p : k 0 = 1
      · have e0 : k 0 = 1 := hk0p
        have e1 : k 1 = -1 := by omega
        have e2 : k 2 = 1 := by omega
        have e3 : k 3 = -1 := by omega
        right; left
        intro j
        match j with
        | ⟨0, _⟩ => simpa using e0
        | ⟨1, _⟩ => simpa using e1
        | ⟨2, _⟩ => simpa using e2
        | ⟨3, _⟩ => simpa using e3
      · have e0 : k 0 = -1 := by omega
        have e1 : k 1 = 1 := by omega
        have e2 : k 2 = -1 := by omega
        have e3 : k 3 = 1 := by omega
        right; right
        intro j
        match j with
        | ⟨0, _⟩ => simpa using e0
        | ⟨1, _⟩ => simpa using e1
        | ⟨2, _⟩ => simpa using e2
        | ⟨3, _⟩ => simpa using e3

  rcases hk_cases with hzero | hpos | hneg
  · have hz : ∀ j, third z j = 0 := by
      intro j
      unfold third
      rw [hk_eq j, hzero j]
      norm_num
    exact Or.inr ⟨hz, fourth_on_quadratic z (hz 0) (hz 1)⟩
  · exfalso
    apply positive_phase_impossible stronger z b hb_lt hz_scaled_lo hz_hi
    · intro j
      unfold third
      rw [hk_eq j, hpos j]
    · intro j
      simp [step, hb_rec_of j, hpos j]
  · left
    have h₀ := hk_eq 0
    have h₁ := hk_eq 1
    rw [hneg 0] at h₀
    rw [hneg 1] at h₁
    norm_num at h₀ h₁
    exact negative_phase_gap z hz_lo h₀ h₁

/-- The length on the original torus is the sum of the rescaled sheet widths. -/
theorem seven_block_density (stronger : Bool) :
    (∑ b : Fin 4, ((upper stronger b.val : ℝ) - (lower stronger : ℝ)) / 576) =
      (if stronger then (49/192 : ℝ) else (73/288 : ℝ)) := by
  have hi : (∑ b : Fin 4, (upper stronger b.val - lower stronger)) =
      (if stronger then (147 : ℤ) else 146) := by
    cases stronger <;> decide +kernel
  simp only [div_eq_mul_inv, ← sum_mul]
  have hr := congrArg (Int.cast (R := ℝ)) hi
  push_cast at hr
  rw [hr]
  cases stronger <;> norm_num

end Erdos142QuadraticSeven

#print axioms Erdos142QuadraticSeven.affine_lift_three
#print axioms Erdos142QuadraticSeven.quadratic_seven_potential
#print axioms Erdos142QuadraticSeven.seven_block_density
