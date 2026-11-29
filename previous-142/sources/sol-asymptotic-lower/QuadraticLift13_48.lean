import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Density 13/48 Quadratic Lifting Block for Erdős Problem 142 (k = 8)

The 1D torus set `S = [0, 1/12) ∪ [1/4, 5/16) ∪ [1/2, 9/16) ∪ [3/4, 13/16)` of Lebesgue
measure `13/48` (strictly exceeding `19/72`) lifts every 8-term quadratic sequence mod 1
(and every 3-term affine sequence mod 1) under `x ↦ {4x}` to a genuine real polynomial
sequence of degree at most 2 (resp. at most 1).

All theorems are verified purely by Lean's kernel (`[propext, Classical.choice, Quot.sound]`
only; zero `sorry`, zero `native_decide`).
-/

namespace Erdos142Quadratic13_48

open Finset

/-- Normalized residue `z(x) = {4x} ∈ [0, 1)`. -/
noncomputable def quadRes (x : ℝ) : ℝ := Int.fract (4 * x)

/-- Torus block `S ⊂ ℝ/ℤ` of density `1/12 + 3/16 = 13/48`:
`{4x} < 1/3` everywhere, and `{4x} < 1/4` on sheets `⌊4x⌋ mod 4 ≠ 0`. -/
def QuadBlock13_48 (x : ℝ) : Prop :=
  quadRes x < 1 / 3 ∧ (⌊4 * x⌋ % 4 ≠ 0 → quadRes x < 1 / 4)

lemma quadRes_nonneg (x : ℝ) : 0 ≤ quadRes x :=
  Int.fract_nonneg (4 * x)

lemma quadBlock_one_periodic (x : ℝ) : QuadBlock13_48 (x + 1) ↔ QuadBlock13_48 x := by
  unfold QuadBlock13_48 quadRes
  have h4 : 4 * (x + 1) = 4 * x + (4 : ℤ) := by push_cast; ring
  rw [h4, Int.fract_add_intCast, Int.floor_add_intCast]
  have hmod : (⌊4 * x⌋ + 4) % 4 = ⌊4 * x⌋ % 4 := by omega
  rw [hmod]

/-- Every 3-term affine progression mod 1 in `QuadBlock13_48` lifts under `{4x}` to a real 3-AP. -/
theorem affine_lift_three_13_48 (x₀ x₁ x₂ : ℝ)
    (h₀ : QuadBlock13_48 x₀) (h₁ : QuadBlock13_48 x₁) (h₂ : QuadBlock13_48 x₂)
    (hap : ∃ m : ℤ, x₂ - 2 * x₁ + x₀ = (m : ℝ)) :
    quadRes x₂ - 2 * quadRes x₁ + quadRes x₀ = 0 := by
  obtain ⟨m, hm⟩ := hap
  have hd : quadRes x₂ - 2 * quadRes x₁ + quadRes x₀ =
      ((4 * m - (⌊4 * x₂⌋ - 2 * ⌊4 * x₁⌋ + ⌊4 * x₀⌋) : ℤ) : ℝ) := by
    unfold quadRes
    have e₀ := Int.fract_add_floor (4 * x₀)
    have e₁ := Int.fract_add_floor (4 * x₁)
    have e₂ := Int.fract_add_floor (4 * x₂)
    push_cast
    linarith
  set k : ℤ := 4 * m - (⌊4 * x₂⌋ - 2 * ⌊4 * x₁⌋ + ⌊4 * x₀⌋)
  have z0n : 0 ≤ quadRes x₀ := quadRes_nonneg x₀
  have z1n : 0 ≤ quadRes x₁ := quadRes_nonneg x₁
  have z2n : 0 ≤ quadRes x₂ := quadRes_nonneg x₂
  have hk_gt : (-1 : ℝ) < (k : ℝ) := by linarith [h₀.1, h₁.1, h₂.1]
  have hk_lt : (k : ℝ) < 1 := by linarith [h₀.1, h₁.1, h₂.1]
  have hk_gt' : (-1 : ℤ) < k := by exact_mod_cast hk_gt
  have hk_lt' : k < 1 := by exact_mod_cast hk_lt
  have hk0 : k = 0 := by omega
  rw [hd, hk0]
  norm_num

/-- Eight-term quadratic sequence modulo 1: all third differences are integers. -/
def IsQuadModOne8 (x : Fin 8 → ℝ) : Prop :=
  ∀ j : Fin 5, ∃ m : ℤ,
    x ⟨j.1 + 3, by omega⟩ - 3 * x ⟨j.1 + 2, by omega⟩ +
      3 * x ⟨j.1 + 1, by omega⟩ - x ⟨j.1, by omega⟩ = (m : ℝ)

private def sheetStep (s2 s1 s0 : ℕ) (h : ℤ) : ℕ :=
  ((3 * (s2 : ℤ) - 3 * (s1 : ℤ) + (s0 : ℤ) - h) % 4).toNat

private def sh3 (neg : Bool) (b0 b1 b2 : ℕ) : ℕ :=
  sheetStep (b2 % 4) (b1 % 4) (b0 % 4) (if neg then -1 else 1)

private def sh4 (neg : Bool) (b0 b1 b2 : ℕ) : ℕ :=
  sheetStep (sh3 neg b0 b1 b2) (b2 % 4) (b1 % 4) (if neg then 1 else -1)

private def sh5 (neg : Bool) (b0 b1 b2 : ℕ) : ℕ :=
  sheetStep (sh4 neg b0 b1 b2) (sh3 neg b0 b1 b2) (b2 % 4) (if neg then -1 else 1)

private def sh6 (neg : Bool) (b0 b1 b2 : ℕ) : ℕ :=
  sheetStep (sh5 neg b0 b1 b2) (sh4 neg b0 b1 b2) (sh3 neg b0 b1 b2) (if neg then 1 else -1)

private def sh7 (neg : Bool) (b0 b1 b2 : ℕ) : ℕ :=
  sheetStep (sh6 neg b0 b1 b2) (sh5 neg b0 b1 b2) (sh4 neg b0 b1 b2) (if neg then -1 else 1)

private def sheetAtNat (neg : Bool) (b0 b1 b2 : ℕ) : ℕ → ℕ
  | 0 => b0 % 4
  | 1 => b1 % 4
  | 2 => b2 % 4
  | 3 => sh3 neg b0 b1 b2
  | 4 => sh4 neg b0 b1 b2
  | 5 => sh5 neg b0 b1 b2
  | 6 => sh6 neg b0 b1 b2
  | 7 => sh7 neg b0 b1 b2
  | _ => 0

private def sheetAt (neg : Bool) (b0 b1 b2 : ℕ) (j : Fin 8) : ℕ :=
  sheetAtNat neg b0 b1 b2 j.1

private lemma sheetAt_0 (neg : Bool) (b0 b1 b2 : ℕ) :
    sheetAt neg b0 b1 b2 0 = b0 % 4 := rfl

private lemma sheetAt_1 (neg : Bool) (b0 b1 b2 : ℕ) :
    sheetAt neg b0 b1 b2 1 = b1 % 4 := rfl

private lemma sheetAt_2 (neg : Bool) (b0 b1 b2 : ℕ) :
    sheetAt neg b0 b1 b2 2 = b2 % 4 := rfl

private lemma sheetAt_3 (neg : Bool) (b0 b1 b2 : ℕ) :
    sheetAt neg b0 b1 b2 3 = sheetStep (b2 % 4) (b1 % 4) (b0 % 4) (if neg then -1 else 1) := rfl

private lemma sheetAt_4 (neg : Bool) (b0 b1 b2 : ℕ) :
    sheetAt neg b0 b1 b2 4 = sheetStep (sheetAt neg b0 b1 b2 3) (b2 % 4) (b1 % 4) (if neg then 1 else -1) := rfl

private lemma sheetAt_5 (neg : Bool) (b0 b1 b2 : ℕ) :
    sheetAt neg b0 b1 b2 5 = sheetStep (sheetAt neg b0 b1 b2 4) (sheetAt neg b0 b1 b2 3) (b2 % 4) (if neg then -1 else 1) := rfl

private lemma sheetAt_6 (neg : Bool) (b0 b1 b2 : ℕ) :
    sheetAt neg b0 b1 b2 6 = sheetStep (sheetAt neg b0 b1 b2 5) (sheetAt neg b0 b1 b2 4) (sheetAt neg b0 b1 b2 3) (if neg then 1 else -1) := rfl

private lemma sheetAt_7 (neg : Bool) (b0 b1 b2 : ℕ) :
    sheetAt neg b0 b1 b2 7 = sheetStep (sheetAt neg b0 b1 b2 6) (sheetAt neg b0 b1 b2 5) (sheetAt neg b0 b1 b2 4) (if neg then -1 else 1) := rfl

private def offsetAt (neg : Bool) : Fin 8 → ℤ
  | ⟨0, _⟩ => 0
  | ⟨1, _⟩ => 0
  | ⟨2, _⟩ => 0
  | ⟨3, _⟩ => if neg then -12 else 12
  | ⟨4, _⟩ => if neg then -24 else 24
  | ⟨5, _⟩ => if neg then -48 else 48
  | ⟨6, _⟩ => if neg then -72 else 72
  | ⟨7, _⟩ => if neg then -108 else 108

private def upperAt (b : ℕ) : ℤ := if b == 0 then 4 else 3

private def binom2 (j : ℕ) : ℤ := ((j * (j - 1) / 2 : ℕ) : ℤ)

private def vec8 (a0 a1 a2 a3 a4 a5 a6 a7 : ℕ) : Fin 8 → ℕ
  | ⟨0, _⟩ => a0
  | ⟨1, _⟩ => a1
  | ⟨2, _⟩ => a2
  | ⟨3, _⟩ => a3
  | ⟨4, _⟩ => a4
  | ⟨5, _⟩ => a5
  | ⟨6, _⟩ => a6
  | ⟨7, _⟩ => a7

private def certUV : ℕ → (Fin 8 → ℕ) × (Fin 8 → ℕ)
  | 0 => (vec8 1 0 0 0 7 0 0 0, vec8 0 0 0 7 0 0 0 1)
  | 1 => (vec8 0 0 0 0 3 0 1 0, vec8 0 0 0 1 0 3 0 0)
  | 2 => (vec8 0 0 3 0 0 0 5 0, vec8 0 0 0 5 0 0 0 3)
  | 3 => (vec8 0 0 0 0 1 0 3 0, vec8 0 0 0 0 0 3 0 1)
  | 4 => (vec8 0 0 1 0 4 0 3 0, vec8 0 1 0 0 0 7 0 0)
  | 5 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 6 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 7 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 8 => (vec8 1 0 3 0 0 0 0 0, vec8 0 3 0 1 0 0 0 0)
  | 9 => (vec8 2 0 0 0 1 0 1 0, vec8 0 3 0 0 0 0 0 1)
  | 10 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 11 => (vec8 1 0 3 0 0 0 0 0, vec8 0 3 0 1 0 0 0 0)
  | 12 => (vec8 1 0 3 0 0 0 0 0, vec8 0 3 0 1 0 0 0 0)
  | 13 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 14 => (vec8 0 0 5 0 0 0 3 0, vec8 0 3 0 0 0 5 0 0)
  | 15 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 16 => (vec8 0 0 0 0 1 0 3 0, vec8 0 0 0 0 0 3 0 1)
  | 17 => (vec8 0 0 3 0 0 0 5 0, vec8 0 0 0 5 0 0 0 3)
  | 18 => (vec8 0 0 0 0 3 0 1 0, vec8 0 0 0 1 0 3 0 0)
  | 19 => (vec8 0 0 3 0 0 0 5 0, vec8 0 0 0 5 0 0 0 3)
  | 20 => (vec8 0 0 1 0 1 0 2 0, vec8 0 0 0 2 0 1 0 1)
  | 21 => (vec8 0 0 3 0 2 0 3 0, vec8 0 2 0 0 0 6 0 0)
  | 22 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 23 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 24 => (vec8 1 0 3 0 0 0 0 0, vec8 0 3 0 1 0 0 0 0)
  | 25 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 26 => (vec8 2 0 0 0 1 0 1 0, vec8 0 3 0 0 0 0 0 1)
  | 27 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 28 => (vec8 0 0 1 0 1 0 2 0, vec8 0 0 0 2 0 1 0 1)
  | 29 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 30 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 31 => (vec8 0 0 3 0 2 0 3 0, vec8 0 2 0 0 0 6 0 0)
  | 32 => (vec8 1 0 0 0 7 0 0 0, vec8 0 0 0 7 0 0 0 1)
  | 33 => (vec8 0 0 0 0 1 0 3 0, vec8 0 0 0 0 0 3 0 1)
  | 34 => (vec8 0 0 3 0 0 0 5 0, vec8 0 0 0 5 0 0 0 3)
  | 35 => (vec8 0 0 0 0 3 0 1 0, vec8 0 0 0 1 0 3 0 0)
  | 36 => (vec8 0 0 1 0 1 0 2 0, vec8 0 0 0 2 0 1 0 1)
  | 37 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 38 => (vec8 0 0 5 0 0 0 3 0, vec8 0 3 0 0 0 5 0 0)
  | 39 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 40 => (vec8 0 0 1 0 1 0 2 0, vec8 0 0 0 2 0 1 0 1)
  | 41 => (vec8 0 0 3 0 1 0 0 0, vec8 0 1 0 3 0 0 0 0)
  | 42 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 43 => (vec8 2 0 0 0 1 0 1 0, vec8 0 3 0 0 0 0 0 1)
  | 44 => (vec8 0 0 3 0 2 0 3 0, vec8 0 2 0 0 0 6 0 0)
  | 45 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 46 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 47 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 48 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 49 => (vec8 0 0 3 0 0 0 5 0, vec8 0 0 0 5 0 0 0 3)
  | 50 => (vec8 0 0 0 0 1 0 3 0, vec8 0 0 0 0 0 3 0 1)
  | 51 => (vec8 0 0 3 0 0 0 5 0, vec8 0 0 0 5 0 0 0 3)
  | 52 => (vec8 0 0 1 0 1 0 2 0, vec8 0 0 0 2 0 1 0 1)
  | 53 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 54 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 55 => (vec8 0 0 3 0 2 0 3 0, vec8 0 2 0 0 0 6 0 0)
  | 56 => (vec8 2 0 0 0 1 0 1 0, vec8 0 3 0 0 0 0 0 1)
  | 57 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 58 => (vec8 0 0 3 0 1 0 0 0, vec8 0 1 0 3 0 0 0 0)
  | 59 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 60 => (vec8 0 0 1 0 1 0 2 0, vec8 0 0 0 2 0 1 0 1)
  | 61 => (vec8 0 0 3 0 2 0 3 0, vec8 0 2 0 0 0 6 0 0)
  | 62 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 63 => (vec8 0 0 1 0 3 0 0 0, vec8 0 0 0 3 0 1 0 0)
  | 64 => (vec8 0 0 0 1 0 3 0 0, vec8 0 0 0 0 3 0 1 0)
  | 65 => (vec8 0 0 0 1 0 4 0 3, vec8 0 0 1 0 0 0 7 0)
  | 66 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 67 => (vec8 0 0 0 1 0 4 0 3, vec8 0 0 1 0 0 0 7 0)
  | 68 => (vec8 0 0 0 1 0 3 0 0, vec8 0 0 0 0 3 0 1 0)
  | 69 => (vec8 0 0 0 1 0 4 0 3, vec8 0 0 1 0 0 0 7 0)
  | 70 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 71 => (vec8 0 0 0 1 0 4 0 3, vec8 0 0 1 0 0 0 7 0)
  | 72 => (vec8 0 0 0 1 0 3 0 0, vec8 0 0 0 0 3 0 1 0)
  | 73 => (vec8 0 0 0 1 0 4 0 3, vec8 0 0 1 0 0 0 7 0)
  | 74 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 75 => (vec8 0 0 0 1 0 4 0 3, vec8 0 0 1 0 0 0 7 0)
  | 76 => (vec8 0 0 0 1 0 3 0 0, vec8 0 0 0 0 3 0 1 0)
  | 77 => (vec8 0 0 0 1 0 4 0 3, vec8 0 0 1 0 0 0 7 0)
  | 78 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 79 => (vec8 0 0 0 1 0 4 0 3, vec8 0 0 1 0 0 0 7 0)
  | 80 => (vec8 0 5 0 0 0 3 0 0, vec8 3 0 0 0 5 0 0 0)
  | 81 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 82 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 83 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 84 => (vec8 0 5 0 0 0 3 0 0, vec8 3 0 0 0 5 0 0 0)
  | 85 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 86 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 87 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 88 => (vec8 0 5 0 0 0 3 0 0, vec8 3 0 0 0 5 0 0 0)
  | 89 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 90 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 91 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 92 => (vec8 0 5 0 0 0 3 0 0, vec8 3 0 0 0 5 0 0 0)
  | 93 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 94 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 95 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 96 => (vec8 0 1 0 1 0 0 0 2, vec8 1 0 0 0 0 0 3 0)
  | 97 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 98 => (vec8 0 3 0 1 0 0 0 0, vec8 1 0 3 0 0 0 0 0)
  | 99 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 100 => (vec8 0 1 0 1 0 0 0 2, vec8 1 0 0 0 0 0 3 0)
  | 101 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 102 => (vec8 0 3 0 1 0 0 0 0, vec8 1 0 3 0 0 0 0 0)
  | 103 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 104 => (vec8 0 1 0 1 0 0 0 2, vec8 1 0 0 0 0 0 3 0)
  | 105 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 106 => (vec8 0 3 0 1 0 0 0 0, vec8 1 0 3 0 0 0 0 0)
  | 107 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 108 => (vec8 0 1 0 1 0 0 0 2, vec8 1 0 0 0 0 0 3 0)
  | 109 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 110 => (vec8 0 3 0 1 0 0 0 0, vec8 1 0 3 0 0 0 0 0)
  | 111 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 112 => (vec8 0 5 0 0 0 3 0 0, vec8 3 0 0 0 5 0 0 0)
  | 113 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 114 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 115 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 116 => (vec8 0 5 0 0 0 3 0 0, vec8 3 0 0 0 5 0 0 0)
  | 117 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 118 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 119 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 120 => (vec8 0 5 0 0 0 3 0 0, vec8 3 0 0 0 5 0 0 0)
  | 121 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 122 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 123 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 124 => (vec8 0 5 0 0 0 3 0 0, vec8 3 0 0 0 5 0 0 0)
  | 125 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 126 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | 127 => (vec8 0 1 0 3 0 0 0 0, vec8 0 0 3 0 1 0 0 0)
  | _ => (vec8 0 0 0 0 0 0 0 0, vec8 0 0 0 0 0 0 0 0)

private def sum8Z (f : Fin 8 → ℤ) : ℤ :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

private def sum8N (f : Fin 8 → ℕ) : ℕ :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

private lemma sum8Z_eq (f : Fin 8 → ℤ) : sum8Z f = ∑ j : Fin 8, f j := by
  simp [sum8Z, Fin.sum_univ_eight]

private lemma sum8N_eq (f : Fin 8 → ℕ) : sum8N f = ∑ j : Fin 8, f j := by
  simp [sum8N, Fin.sum_univ_eight]

private def certIdxOk (idx : Fin 128) : Bool :=
  let neg := decide (64 ≤ idx.1)
  let rem := idx.1 % 64
  let b0 := rem / 16
  let b1 := (rem / 4) % 4
  let b2 := rem % 4
  let uv := certUV idx.1
  let u := uv.1
  let v := uv.2
  let diff (j : Fin 8) : ℤ := (v j : ℤ) - (u j : ℤ)
  (sum8Z diff == 0) &&
  (sum8Z (fun j => (j.1 : ℤ) * diff j) == 0) &&
  (sum8Z (fun j => binom2 j.1 * diff j) == 0) &&
  (0 < sum8N v) &&
  (sum8Z (fun j => (u j : ℤ) * offsetAt neg j +
      (v j : ℤ) * (upperAt (sheetAt neg b0 b1 b2 j) - offsetAt neg j)) ≤ 0)

private theorem all_certs_ok : (List.finRange 128).all certIdxOk = true := by
  decide +kernel

private theorem farkas_contradiction
    (a₀ a₁ a₂ : ℝ) (o : Fin 8 → ℤ) (U : Fin 8 → ℤ) (u v : Fin 8 → ℕ)
    (hlo : ∀ j : Fin 8, 0 ≤ a₀ + (j.1 : ℝ) * a₁ + (binom2 j.1 : ℝ) * a₂ + (o j : ℝ))
    (hhi : ∀ j : Fin 8, a₀ + (j.1 : ℝ) * a₁ + (binom2 j.1 : ℝ) * a₂ + (o j : ℝ) < (U j : ℝ))
    (hs0 : (∑ j : Fin 8, ((v j : ℤ) - (u j : ℤ))) = 0)
    (hs1 : (∑ j : Fin 8, (j.1 : ℤ) * ((v j : ℤ) - (u j : ℤ))) = 0)
    (hs2 : (∑ j : Fin 8, binom2 j.1 * ((v j : ℤ) - (u j : ℤ))) = 0)
    (hpos : 0 < ∑ j : Fin 8, v j)
    (hslack : (∑ j : Fin 8, ((u j : ℤ) * o j + (v j : ℤ) * (U j - o j))) ≤ 0) :
    False := by
  let P : Fin 8 → ℝ := fun j => a₀ + (j.1 : ℝ) * a₁ + (binom2 j.1 : ℝ) * a₂
  have hvpos : 0 < ∑ j : Fin 8, (v j : ℝ) * ((U j : ℝ) - (o j : ℝ) - P j) := by
    have hex : ∃ j₀ ∈ (univ : Finset (Fin 8)), 0 < v j₀ := by
      by_contra! hall
      have hzero : ∑ j : Fin 8, v j = 0 := sum_eq_zero fun j hj => Nat.eq_zero_of_le_zero (hall j hj)
      omega
    obtain ⟨j₀, hj₀, hv₀⟩ := hex
    apply Finset.sum_pos'
    · intro j _
      exact mul_nonneg (Nat.cast_nonneg _) (by linarith [hhi j])
    · refine ⟨j₀, hj₀, mul_pos (Nat.cast_pos.mpr hv₀) (by linarith [hhi j₀])⟩
  have hunonneg : 0 ≤ ∑ j : Fin 8, (u j : ℝ) * ((o j : ℝ) + P j) := by
    apply Finset.sum_nonneg
    intro j _
    exact mul_nonneg (Nat.cast_nonneg _) (by linarith [hlo j])
  have hcomb : 0 < ∑ j : Fin 8,
      ((u j : ℝ) * ((o j : ℝ) + P j) + (v j : ℝ) * ((U j : ℝ) - (o j : ℝ) - P j)) := by
    rw [sum_add_distrib]
    linarith
  have rs0 : (∑ j : Fin 8, ((u j : ℝ) - (v j : ℝ))) = 0 := by
    have hcast := congrArg (Int.cast (R := ℝ)) hs0
    push_cast at hcast
    have hneg : (∑ j : Fin 8, ((u j : ℝ) - (v j : ℝ))) =
        -(∑ j : Fin 8, ((v j : ℝ) - (u j : ℝ))) := by
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun j _ => by ring
    rw [hneg, hcast, neg_zero]
  have rs1 : (∑ j : Fin 8, (j.1 : ℝ) * ((u j : ℝ) - (v j : ℝ))) = 0 := by
    have hcast := congrArg (Int.cast (R := ℝ)) hs1
    push_cast at hcast
    have hneg : (∑ j : Fin 8, (j.1 : ℝ) * ((u j : ℝ) - (v j : ℝ))) =
        -(∑ j : Fin 8, (j.1 : ℝ) * ((v j : ℝ) - (u j : ℝ))) := by
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun j _ => by ring
    rw [hneg, hcast, neg_zero]
  have rs2 : (∑ j : Fin 8, (binom2 j.1 : ℝ) * ((u j : ℝ) - (v j : ℝ))) = 0 := by
    have hcast := congrArg (Int.cast (R := ℝ)) hs2
    push_cast at hcast
    have hneg : (∑ j : Fin 8, (binom2 j.1 : ℝ) * ((u j : ℝ) - (v j : ℝ))) =
        -(∑ j : Fin 8, (binom2 j.1 : ℝ) * ((v j : ℝ) - (u j : ℝ))) := by
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun j _ => by ring
    rw [hneg, hcast, neg_zero]
  have hpoly : (∑ j : Fin 8, ((u j : ℝ) - (v j : ℝ)) * P j) = 0 := by
    calc
      ∑ j : Fin 8, ((u j : ℝ) - (v j : ℝ)) * P j
          = ∑ j : Fin 8, (a₀ * ((u j : ℝ) - (v j : ℝ)) +
              a₁ * ((j.1 : ℝ) * ((u j : ℝ) - (v j : ℝ))) +
              a₂ * ((binom2 j.1 : ℝ) * ((u j : ℝ) - (v j : ℝ)))) := by
            refine sum_congr rfl fun j _ => ?_
            dsimp [P]
            ring
      _ = a₀ * (∑ j : Fin 8, ((u j : ℝ) - (v j : ℝ))) +
            a₁ * (∑ j : Fin 8, (j.1 : ℝ) * ((u j : ℝ) - (v j : ℝ))) +
            a₂ * (∑ j : Fin 8, (binom2 j.1 : ℝ) * ((u j : ℝ) - (v j : ℝ))) := by
            simp only [sum_add_distrib, ← mul_sum]
      _ = 0 := by rw [rs0, rs1, rs2]; ring
  have hslackR : (∑ j : Fin 8, ((u j : ℝ) * (o j : ℝ) + (v j : ℝ) * ((U j : ℝ) - (o j : ℝ)))) ≤ 0 := by
    have hcast : ((∑ j : Fin 8, ((u j : ℤ) * o j + (v j : ℤ) * (U j - o j)) : ℤ) : ℝ) ≤ 0 := by
      exact_mod_cast hslack
    push_cast at hcast
    exact hcast
  have hsplit : (∑ j : Fin 8,
      ((u j : ℝ) * ((o j : ℝ) + P j) + (v j : ℝ) * ((U j : ℝ) - (o j : ℝ) - P j))) =
      (∑ j : Fin 8, ((u j : ℝ) * (o j : ℝ) + (v j : ℝ) * ((U j : ℝ) - (o j : ℝ)))) +
      (∑ j : Fin 8, ((u j : ℝ) - (v j : ℝ)) * P j) := by
    rw [← sum_add_distrib]
    refine sum_congr rfl fun j _ => by ring
  rw [hsplit, hpoly] at hcomb
  linarith

private lemma alternating_impossible
    (z : Fin 8 → ℝ) (b : Fin 8 → ℕ) (neg : Bool)
    (hb_lt : ∀ j : Fin 8, b j < 4)
    (hz_lo : ∀ j : Fin 8, 0 ≤ z j)
    (hz_hi : ∀ j : Fin 8, z j < if b j = 0 then (1 / 3 : ℝ) else 1 / 4)
    (hz_diff : ∀ j : Fin 5,
      z ⟨j.1 + 3, by omega⟩ - 3 * z ⟨j.1 + 2, by omega⟩ +
        3 * z ⟨j.1 + 1, by omega⟩ - z ⟨j.1, by omega⟩ =
      ((if neg then -((-1 : ℤ) ^ j.1) else (-1 : ℤ) ^ j.1 : ℤ) : ℝ))
    (hb_rec : ∀ j : Fin 5,
      b ⟨j.1 + 3, by omega⟩ =
        ((3 * (b ⟨j.1 + 2, by omega⟩ : ℤ) - 3 * (b ⟨j.1 + 1, by omega⟩ : ℤ) +
          (b ⟨j.1, by omega⟩ : ℤ) -
          (if neg then -((-1 : ℤ) ^ j.1) else (-1 : ℤ) ^ j.1)) % 4).toNat) :
    False := by
  let b0 := b 0; let b1 := b 1; let b2 := b 2
  have hb0 : b0 < 4 := hb_lt 0
  have hb1 : b1 < 4 := hb_lt 1
  have hb2 : b2 < 4 := hb_lt 2
  have hsheet_eq : ∀ j : Fin 8, b j = sheetAt neg b0 b1 b2 j := by
    have h0 : b 0 = sheetAt neg b0 b1 b2 0 := by
      rw [sheetAt_0, Nat.mod_eq_of_lt hb0]
    have h1 : b 1 = sheetAt neg b0 b1 b2 1 := by
      rw [sheetAt_1, Nat.mod_eq_of_lt hb1]
    have h2 : b 2 = sheetAt neg b0 b1 b2 2 := by
      rw [sheetAt_2, Nat.mod_eq_of_lt hb2]
    have h3 : b 3 = sheetAt neg b0 b1 b2 3 := by
      have r := hb_rec 0
      change b 3 = sheetStep b2 b1 b0 (if neg then -1 else 1) at r
      rw [sheetAt_3, Nat.mod_eq_of_lt hb0, Nat.mod_eq_of_lt hb1, Nat.mod_eq_of_lt hb2]
      exact r
    have h4 : b 4 = sheetAt neg b0 b1 b2 4 := by
      have r := hb_rec 1
      change b 4 = sheetStep (b 3) b2 b1 (if neg then 1 else -1) at r
      rw [sheetAt_4, ← h3, Nat.mod_eq_of_lt hb1, Nat.mod_eq_of_lt hb2]
      exact r
    have h5 : b 5 = sheetAt neg b0 b1 b2 5 := by
      have r := hb_rec 2
      change b 5 = sheetStep (b 4) (b 3) b2 (if neg then -1 else 1) at r
      rw [sheetAt_5, ← h3, ← h4, Nat.mod_eq_of_lt hb2]
      exact r
    have h6 : b 6 = sheetAt neg b0 b1 b2 6 := by
      have r := hb_rec 3
      change b 6 = sheetStep (b 5) (b 4) (b 3) (if neg then 1 else -1) at r
      rw [sheetAt_6, ← h3, ← h4, ← h5]
      exact r
    have h7 : b 7 = sheetAt neg b0 b1 b2 7 := by
      have r := hb_rec 4
      change b 7 = sheetStep (b 6) (b 5) (b 4) (if neg then -1 else 1) at r
      rw [sheetAt_7, ← h4, ← h5, ← h6]
      exact r
    intro j
    match j with
    | ⟨0, _⟩ => exact h0
    | ⟨1, _⟩ => exact h1
    | ⟨2, _⟩ => exact h2
    | ⟨3, _⟩ => exact h3
    | ⟨4, _⟩ => exact h4
    | ⟨5, _⟩ => exact h5
    | ⟨6, _⟩ => exact h6
    | ⟨7, _⟩ => exact h7
  let a₀ : ℝ := 12 * z 0
  let a₁ : ℝ := 12 * (z 1 - z 0)
  let a₂ : ℝ := 12 * (z 2 - 2 * z 1 + z 0)
  have hz_poly : ∀ j : Fin 8,
      12 * z j = a₀ + (j.1 : ℝ) * a₁ + (binom2 j.1 : ℝ) * a₂ + (offsetAt neg j : ℝ) := by
    have d0 := hz_diff 0; have d1 := hz_diff 1; have d2 := hz_diff 2
    have d3 := hz_diff 3; have d4 := hz_diff 4
    change z 3 - 3 * z 2 + 3 * z 1 - z 0 = _ at d0
    change z 4 - 3 * z 3 + 3 * z 2 - z 1 = _ at d1
    change z 5 - 3 * z 4 + 3 * z 3 - z 2 = _ at d2
    change z 6 - 3 * z 5 + 3 * z 4 - z 3 = _ at d3
    change z 7 - 3 * z 6 + 3 * z 5 - z 4 = _ at d4
    cases neg
    · norm_num at d0 d1 d2 d3 d4
      intro j
      fin_cases j <;> dsimp [a₀, a₁, a₂, binom2, offsetAt] <;> norm_num <;> linarith
    · norm_num at d0 d1 d2 d3 d4
      intro j
      fin_cases j <;> dsimp [a₀, a₁, a₂, binom2, offsetAt] <;> norm_num <;> linarith
  let idx : Fin 128 := ⟨(if neg then 64 else 0) + 16 * b0 + 4 * b1 + b2, by
    cases neg <;> simp <;> omega⟩
  have hcert := List.all_eq_true.mp all_certs_ok idx (List.mem_finRange idx)
  have hneg_eq : decide (64 ≤ idx.1) = neg := by
    cases neg <;> simp [idx] <;> omega
  have hrem0 : idx.1 % 64 / 16 = b0 := by
    cases neg <;> simp [idx] <;> omega
  have hrem1 : (idx.1 % 64 / 4) % 4 = b1 := by
    cases neg <;> simp [idx] <;> omega
  have hrem2 : idx.1 % 64 % 4 = b2 := by
    cases neg <;> simp [idx] <;> omega
  simp only [certIdxOk, hneg_eq, hrem0, hrem1, hrem2, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hcert
  rcases hcert with ⟨⟨⟨⟨hs0, hs1⟩, hs2⟩, hpos⟩, hslack⟩
  let u := (certUV idx.1).1
  let v := (certUV idx.1).2
  apply farkas_contradiction a₀ a₁ a₂ (offsetAt neg) (fun j => upperAt (sheetAt neg b0 b1 b2 j)) u v
  · intro j
    rw [← hz_poly j]
    linarith [hz_lo j]
  · intro j
    rw [← hz_poly j]
    have hlt := hz_hi j
    rw [hsheet_eq j] at hlt
    by_cases hz0 : sheetAt neg b0 b1 b2 j = 0
    · simp only [upperAt, hz0, beq_self_eq_true, ↓reduceIte]
      simp only [hz0, ↓reduceIte] at hlt
      push_cast
      linarith
    · have hne : (sheetAt neg b0 b1 b2 j == 0) = false := beq_false_of_ne hz0
      simp only [upperAt, hne]
      simp only [hz0, ↓reduceIte] at hlt
      push_cast
      linarith
  · rw [← sum8Z_eq]; exact hs0
  · rw [← sum8Z_eq]; exact hs1
  · rw [← sum8Z_eq]; exact hs2
  · rw [← sum8N_eq]; exact hpos
  · rw [← sum8Z_eq]; exact hslack

/-- Main theorem: every 8-term quadratic sequence modulo 1 contained in `QuadBlock13_48`
lifts under `x ↦ {4x}` to a genuine real sequence with vanishing third differences. -/
theorem quadratic_lift_eight_13_48 (x : Fin 8 → ℝ)
    (hS : ∀ i : Fin 8, QuadBlock13_48 (x i))
    (hq : IsQuadModOne8 x) :
    ∀ j : Fin 5,
      quadRes (x ⟨j.1 + 3, by omega⟩) - 3 * quadRes (x ⟨j.1 + 2, by omega⟩) +
        3 * quadRes (x ⟨j.1 + 1, by omega⟩) - quadRes (x ⟨j.1, by omega⟩) = 0 := by
  let z : Fin 8 → ℝ := fun i => quadRes (x i)
  let m : Fin 8 → ℤ := fun i => ⌊4 * x i⌋
  let b : Fin 8 → ℕ := fun i => (m i % 4).toNat
  have hm_eq : ∀ i : Fin 8, 4 * x i = (m i : ℝ) + z i := fun i => by
    dsimp [m, z, quadRes]
    linarith [Int.fract_add_floor (4 * x i)]
  have hz_lo : ∀ i : Fin 8, 0 ≤ z i := fun i => quadRes_nonneg (x i)
  have hz_hi : ∀ i : Fin 8, z i < if b i = 0 then (1 / 3 : ℝ) else 1 / 4 := by
    intro i
    have hi := hS i
    by_cases hbi : b i = 0
    · simp only [hbi, ↓reduceIte]
      exact hi.1
    · simp only [hbi, ↓reduceIte]
      have hmmod : m i % 4 ≠ 0 := by
        intro hzero
        apply hbi
        simp [b, hzero]
      exact hi.2 hmmod
  have hz_lt13 : ∀ i : Fin 8, z i < 1 / 3 := fun i => (hS i).1
  have hb_lt : ∀ i : Fin 8, b i < 4 := fun i => by
    dsimp [b]
    have h0 : 0 ≤ m i % 4 := Int.emod_nonneg _ (by norm_num)
    have h1 : m i % 4 < 4 := Int.emod_lt_of_pos _ (by norm_num)
    omega
  have hb_cast : ∀ i : Fin 8, (b i : ℤ) = m i % 4 := fun i => by
    dsimp [b]
    have h0 : 0 ≤ m i % 4 := Int.emod_nonneg _ (by norm_num)
    omega
  have hk_exists : ∀ j : Fin 5, ∃ k : ℤ,
      z ⟨j.1 + 3, by omega⟩ - 3 * z ⟨j.1 + 2, by omega⟩ +
        3 * z ⟨j.1 + 1, by omega⟩ - z ⟨j.1, by omega⟩ = (k : ℝ) ∧
      (4 ∣ (m ⟨j.1 + 3, by omega⟩ - 3 * m ⟨j.1 + 2, by omega⟩ +
        3 * m ⟨j.1 + 1, by omega⟩ - m ⟨j.1, by omega⟩ + k)) := by
    intro j
    obtain ⟨q, hq⟩ := hq j
    refine ⟨4 * q - (m ⟨j.1 + 3, by omega⟩ - 3 * m ⟨j.1 + 2, by omega⟩ +
        3 * m ⟨j.1 + 1, by omega⟩ - m ⟨j.1, by omega⟩), ?_, ⟨q, by ring⟩⟩
    have e0 := hm_eq ⟨j.1, by omega⟩
    have e1 := hm_eq ⟨j.1 + 1, by omega⟩
    have e2 := hm_eq ⟨j.1 + 2, by omega⟩
    have e3 := hm_eq ⟨j.1 + 3, by omega⟩
    push_cast
    linarith
  choose k hk_eq hk_div using hk_exists
  have hk_bound : ∀ j : Fin 5, -1 ≤ k j ∧ k j ≤ 1 := fun j => by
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
  have hadj : ∀ j : Fin 4,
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
  have hb_rec_of : ∀ j : Fin 5,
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
  have hk_cases : (∀ j : Fin 5, k j = 0) ∨
      (∀ j : Fin 5, k j = (-1 : ℤ) ^ j.1) ∨
      (∀ j : Fin 5, k j = -((-1 : ℤ) ^ j.1)) := by
    have b0 := hk_bound 0; have b1 := hk_bound 1; have b2 := hk_bound 2
    have b3 := hk_bound 3; have b4 := hk_bound 4
    have h01 := hadj 0; have h12 := hadj 1; have h23 := hadj 2; have h34 := hadj 3
    change -3 < 3 * k 0 + k 1 ∧ 3 * k 0 + k 1 < 3 ∧ -3 < k 0 + 3 * k 1 ∧ k 0 + 3 * k 1 < 3 at h01
    change -3 < 3 * k 1 + k 2 ∧ 3 * k 1 + k 2 < 3 ∧ -3 < k 1 + 3 * k 2 ∧ k 1 + 3 * k 2 < 3 at h12
    change -3 < 3 * k 2 + k 3 ∧ 3 * k 2 + k 3 < 3 ∧ -3 < k 2 + 3 * k 3 ∧ k 2 + 3 * k 3 < 3 at h23
    change -3 < 3 * k 3 + k 4 ∧ 3 * k 3 + k 4 < 3 ∧ -3 < k 3 + 3 * k 4 ∧ k 3 + 3 * k 4 < 3 at h34
    change -1 ≤ k 0 ∧ k 0 ≤ 1 at b0
    change -1 ≤ k 1 ∧ k 1 ≤ 1 at b1
    change -1 ≤ k 2 ∧ k 2 ≤ 1 at b2
    change -1 ≤ k 3 ∧ k 3 ≤ 1 at b3
    change -1 ≤ k 4 ∧ k 4 ≤ 1 at b4
    by_cases hk0 : k 0 = 0
    · have e0 : k 0 = 0 := hk0
      have e1 : k 1 = 0 := by omega
      have e2 : k 2 = 0 := by omega
      have e3 : k 3 = 0 := by omega
      have e4 : k 4 = 0 := by omega
      left
      intro j
      match j with
      | ⟨0, _⟩ => exact e0
      | ⟨1, _⟩ => exact e1
      | ⟨2, _⟩ => exact e2
      | ⟨3, _⟩ => exact e3
      | ⟨4, _⟩ => exact e4
    · by_cases hk0p : k 0 = 1
      · have e0 : k 0 = 1 := hk0p
        have e1 : k 1 = -1 := by omega
        have e2 : k 2 = 1 := by omega
        have e3 : k 3 = -1 := by omega
        have e4 : k 4 = 1 := by omega
        right; left
        intro j
        match j with
        | ⟨0, _⟩ => simpa using e0
        | ⟨1, _⟩ => simpa using e1
        | ⟨2, _⟩ => simpa using e2
        | ⟨3, _⟩ => simpa using e3
        | ⟨4, _⟩ => simpa using e4
      · have e0 : k 0 = -1 := by omega
        have e1 : k 1 = 1 := by omega
        have e2 : k 2 = -1 := by omega
        have e3 : k 3 = 1 := by omega
        have e4 : k 4 = -1 := by omega
        right; right
        intro j
        match j with
        | ⟨0, _⟩ => simpa using e0
        | ⟨1, _⟩ => simpa using e1
        | ⟨2, _⟩ => simpa using e2
        | ⟨3, _⟩ => simpa using e3
        | ⟨4, _⟩ => simpa using e4
  rcases hk_cases with hzero | hpos | hneg
  · intro j
    change z ⟨j.1 + 3, by omega⟩ - 3 * z ⟨j.1 + 2, by omega⟩ +
        3 * z ⟨j.1 + 1, by omega⟩ - z ⟨j.1, by omega⟩ = 0
    rw [hk_eq j, hzero j]
    norm_num
  · exfalso
    refine alternating_impossible z b false hb_lt hz_lo hz_hi ?_ ?_
    · intro j; simpa using hk_eq j |>.trans (congrArg (Int.cast (R := ℝ)) (hpos j))
    · intro j; simp [hb_rec_of j, hpos j]
  · exfalso
    refine alternating_impossible z b true hb_lt hz_lo hz_hi ?_ ?_
    · intro j; simpa using hk_eq j |>.trans (congrArg (Int.cast (R := ℝ)) (hneg j))
    · intro j; simp [hb_rec_of j, hneg j]

end Erdos142Quadratic13_48

#print axioms Erdos142Quadratic13_48.affine_lift_three_13_48
#print axioms Erdos142Quadratic13_48.quadratic_lift_eight_13_48
