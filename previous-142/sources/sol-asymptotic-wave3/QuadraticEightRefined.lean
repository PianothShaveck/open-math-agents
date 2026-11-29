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
# An eight-term quadratic potential block of density 1711/6144

The fourth-difference stencil is \((T-1)^4(T+1)^3\). It cancels the
alternating corrections to the square of a lifted quadratic. Integer Farkas
separators bound its quadratic coefficient away from zero in the nonlifting
cases.
-/

namespace Erdos142QuadraticEightRefined

open Finset
open scoped BigOperators

noncomputable def res (x : ℝ) : ℝ := Int.fract (8*x)

def caps : Array ℤ := #[256, 191, 191, 256, 179, 191, 191, 256]
def upper (b : ℕ) : ℤ := caps.getD b 0

def QuadBlock1711_6144 (x : ℝ) : Prop :=
  768 * res x < (upper (⌊8*x⌋ % 8).toNat : ℝ)

def third (z : Fin 8 → ℝ) (j : Fin 5) : ℝ :=
  z ⟨j.val+3, by omega⟩ - 3 * z ⟨j.val+2, by omega⟩ +
    3 * z ⟨j.val+1, by omega⟩ - z ⟨j.val, by omega⟩

def IsQuadModOne8 (x : Fin 8 → ℝ) : Prop := ∀ j, ∃ h : ℤ, third x j = (h : ℝ)

noncomputable def fourth (z : Fin 8 → ℝ) : ℝ :=
  z 0 - z 1 - 3*z 2 + 3*z 3 + 3*z 4 - 3*z 5 - z 6 + z 7

private lemma upper_le (b : Fin 8) : upper b.val ≤ 256 := by
  fin_cases b <;> decide +kernel

private lemma res_lt (x : ℝ) (hx : QuadBlock1711_6144 x) : res x < 1/3 := by
  have hb : (⌊8*x⌋ % 8).toNat < 8 := by
    have := Int.emod_lt_of_pos ⌊8*x⌋ (by norm_num : (0 : ℤ) < 8)
    omega
  have h : (upper (⌊8*x⌋ % 8).toNat : ℝ) ≤ 256 := by exact_mod_cast upper_le ⟨_, hb⟩
  delta QuadBlock1711_6144 at hx
  linarith

theorem affine_lift_three (x₀ x₁ x₂ : ℝ)
    (h₀ : QuadBlock1711_6144 x₀) (h₁ : QuadBlock1711_6144 x₁) (h₂ : QuadBlock1711_6144 x₂)
    (h : ∃ m : ℤ, x₂ - 2 * x₁ + x₀ = (m : ℝ)) :
    res x₂ - 2 * res x₁ + res x₀ = 0 := by
  obtain ⟨m, hm⟩ := h
  let k : ℤ := 8*m - (⌊8*x₂⌋ - 2*⌊8*x₁⌋ + ⌊8*x₀⌋)
  have he : res x₂ - 2 * res x₁ + res x₀ = (k : ℝ) := by
    unfold res k
    push_cast
    linarith [Int.fract_add_floor (8*x₀), Int.fract_add_floor (8*x₁), Int.fract_add_floor (8*x₂)]
  have hlo : (-1 : ℝ) < (k : ℝ) := by
    linarith [res_lt x₁ h₁, show 0 ≤ res x₀ from Int.fract_nonneg _, show 0 ≤ res x₂ from Int.fract_nonneg _]
  have hhi : (k : ℝ) < 1 := by
    linarith [res_lt x₀ h₀, res_lt x₂ h₂, show 0 ≤ res x₁ from Int.fract_nonneg _]
  have hl : (-1 : ℤ) < k := by exact_mod_cast hlo
  have hu : k < 1 := by exact_mod_cast hhi
  have hk : k = 0 := by omega
  rw [he, hk]
  norm_num

private def defect (neg : Bool) (j : ℕ) : ℤ :=
  if neg then -((-1 : ℤ)^j) else (-1 : ℤ)^j

private def step (b₂ b₁ b₀ : ℕ) (h : ℤ) : ℕ :=
  ((3 * (b₂ : ℤ) - 3 * (b₁ : ℤ) + (b₀ : ℤ) - h) % 8).toNat

private def sheets (neg : Bool) (b₀ b₁ b₂ : ℕ) : Fin 8 → ℕ :=
  let b₃ := step b₂ b₁ b₀ (defect neg 0)
  let b₄ := step b₃ b₂ b₁ (defect neg 1)
  let b₅ := step b₄ b₃ b₂ (defect neg 2)
  let b₆ := step b₅ b₄ b₃ (defect neg 3)
  let b₇ := step b₆ b₅ b₄ (defect neg 4)
  fun
    | ⟨0, _⟩ => b₀
    | ⟨1, _⟩ => b₁
    | ⟨2, _⟩ => b₂
    | ⟨3, _⟩ => b₃
    | ⟨4, _⟩ => b₄
    | ⟨5, _⟩ => b₅
    | ⟨6, _⟩ => b₆
    | ⟨7, _⟩ => b₇

private def offset (neg : Bool) (j : Fin 8) : ℤ :=
  if (j.val % 2 == 0) == neg then 192 else 0

private def binom2 (j : Fin 8) : ℤ := (j.val * (j.val - 1) / 2 : ℕ)

private def sum8 (f : Fin 8 → ℤ) : ℤ :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

private lemma sum8_eq (f : Fin 8 → ℤ) : sum8 f = ∑ j, f j := by
  simp [sum8, Fin.sum_univ_eight]

private def relations : Array (Array ℤ) := #[
  #[-1, 2, -1, 0, 0, 0, 0, 0],
  #[1, -2, 1, 0, 0, 0, 0, 0],
  #[-2, 3, 0, -1, 0, 0, 0, 0],
  #[2, -3, 0, 1, 0, 0, 0, 0],
  #[-3, 4, 0, 0, -1, 0, 0, 0],
  #[3, -4, 0, 0, 1, 0, 0, 0],
  #[-4, 5, 0, 0, 0, -1, 0, 0],
  #[4, -5, 0, 0, 0, 1, 0, 0],
  #[-5, 6, 0, 0, 0, 0, -1, 0],
  #[5, -6, 0, 0, 0, 0, 1, 0],
  #[-6, 7, 0, 0, 0, 0, 0, -1],
  #[6, -7, 0, 0, 0, 0, 0, 1],
  #[-1, 0, 3, -2, 0, 0, 0, 0],
  #[1, 0, -3, 2, 0, 0, 0, 0],
  #[-1, 0, 2, 0, -1, 0, 0, 0],
  #[1, 0, -2, 0, 1, 0, 0, 0],
  #[-3, 0, 5, 0, 0, -2, 0, 0],
  #[3, 0, -5, 0, 0, 2, 0, 0],
  #[-2, 0, 3, 0, 0, 0, -1, 0],
  #[2, 0, -3, 0, 0, 0, 1, 0],
  #[-5, 0, 7, 0, 0, 0, 0, -2],
  #[5, 0, -7, 0, 0, 0, 0, 2],
  #[-1, 0, 0, 4, -3, 0, 0, 0],
  #[1, 0, 0, -4, 3, 0, 0, 0],
  #[-2, 0, 0, 5, 0, -3, 0, 0],
  #[2, 0, 0, -5, 0, 3, 0, 0],
  #[-1, 0, 0, 2, 0, 0, -1, 0],
  #[1, 0, 0, -2, 0, 0, 1, 0],
  #[-4, 0, 0, 7, 0, 0, 0, -3],
  #[4, 0, 0, -7, 0, 0, 0, 3],
  #[-1, 0, 0, 0, 5, -4, 0, 0],
  #[1, 0, 0, 0, -5, 4, 0, 0],
  #[-1, 0, 0, 0, 3, 0, -2, 0],
  #[1, 0, 0, 0, -3, 0, 2, 0],
  #[-3, 0, 0, 0, 7, 0, 0, -4],
  #[3, 0, 0, 0, -7, 0, 0, 4],
  #[-1, 0, 0, 0, 0, 6, -5, 0],
  #[1, 0, 0, 0, 0, -6, 5, 0],
  #[-2, 0, 0, 0, 0, 7, 0, -5],
  #[2, 0, 0, 0, 0, -7, 0, 5],
  #[-1, 0, 0, 0, 0, 0, 7, -6],
  #[1, 0, 0, 0, 0, 0, -7, 6],
  #[0, -1, 2, -1, 0, 0, 0, 0],
  #[0, 1, -2, 1, 0, 0, 0, 0],
  #[0, -2, 3, 0, -1, 0, 0, 0],
  #[0, 2, -3, 0, 1, 0, 0, 0],
  #[0, -3, 4, 0, 0, -1, 0, 0],
  #[0, 3, -4, 0, 0, 1, 0, 0],
  #[0, -4, 5, 0, 0, 0, -1, 0],
  #[0, 4, -5, 0, 0, 0, 1, 0],
  #[0, -5, 6, 0, 0, 0, 0, -1],
  #[0, 5, -6, 0, 0, 0, 0, 1],
  #[0, -1, 0, 3, -2, 0, 0, 0],
  #[0, 1, 0, -3, 2, 0, 0, 0],
  #[0, -1, 0, 2, 0, -1, 0, 0],
  #[0, 1, 0, -2, 0, 1, 0, 0],
  #[0, -3, 0, 5, 0, 0, -2, 0],
  #[0, 3, 0, -5, 0, 0, 2, 0],
  #[0, -2, 0, 3, 0, 0, 0, -1],
  #[0, 2, 0, -3, 0, 0, 0, 1],
  #[0, -1, 0, 0, 4, -3, 0, 0],
  #[0, 1, 0, 0, -4, 3, 0, 0],
  #[0, -2, 0, 0, 5, 0, -3, 0],
  #[0, 2, 0, 0, -5, 0, 3, 0],
  #[0, -1, 0, 0, 2, 0, 0, -1],
  #[0, 1, 0, 0, -2, 0, 0, 1],
  #[0, -1, 0, 0, 0, 5, -4, 0],
  #[0, 1, 0, 0, 0, -5, 4, 0],
  #[0, -1, 0, 0, 0, 3, 0, -2],
  #[0, 1, 0, 0, 0, -3, 0, 2],
  #[0, -1, 0, 0, 0, 0, 6, -5],
  #[0, 1, 0, 0, 0, 0, -6, 5],
  #[0, 0, -1, 2, -1, 0, 0, 0],
  #[0, 0, 1, -2, 1, 0, 0, 0],
  #[0, 0, -2, 3, 0, -1, 0, 0],
  #[0, 0, 2, -3, 0, 1, 0, 0],
  #[0, 0, -3, 4, 0, 0, -1, 0],
  #[0, 0, 3, -4, 0, 0, 1, 0],
  #[0, 0, -4, 5, 0, 0, 0, -1],
  #[0, 0, 4, -5, 0, 0, 0, 1],
  #[0, 0, -1, 0, 3, -2, 0, 0],
  #[0, 0, 1, 0, -3, 2, 0, 0],
  #[0, 0, -1, 0, 2, 0, -1, 0],
  #[0, 0, 1, 0, -2, 0, 1, 0],
  #[0, 0, -3, 0, 5, 0, 0, -2],
  #[0, 0, 3, 0, -5, 0, 0, 2],
  #[0, 0, -1, 0, 0, 4, -3, 0],
  #[0, 0, 1, 0, 0, -4, 3, 0],
  #[0, 0, -2, 0, 0, 5, 0, -3],
  #[0, 0, 2, 0, 0, -5, 0, 3],
  #[0, 0, -1, 0, 0, 0, 5, -4],
  #[0, 0, 1, 0, 0, 0, -5, 4],
  #[0, 0, 0, -1, 2, -1, 0, 0],
  #[0, 0, 0, 1, -2, 1, 0, 0],
  #[0, 0, 0, -2, 3, 0, -1, 0],
  #[0, 0, 0, 2, -3, 0, 1, 0],
  #[0, 0, 0, -3, 4, 0, 0, -1],
  #[0, 0, 0, 3, -4, 0, 0, 1],
  #[0, 0, 0, -1, 0, 3, -2, 0],
  #[0, 0, 0, 1, 0, -3, 2, 0],
  #[0, 0, 0, -1, 0, 2, 0, -1],
  #[0, 0, 0, 1, 0, -2, 0, 1],
  #[0, 0, 0, -1, 0, 0, 4, -3],
  #[0, 0, 0, 1, 0, 0, -4, 3],
  #[0, 0, 0, 0, -1, 2, -1, 0],
  #[0, 0, 0, 0, 1, -2, 1, 0],
  #[0, 0, 0, 0, -2, 3, 0, -1],
  #[0, 0, 0, 0, 2, -3, 0, 1],
  #[0, 0, 0, 0, -1, 0, 3, -2],
  #[0, 0, 0, 0, 1, 0, -3, 2],
  #[0, 0, 0, 0, 0, -1, 2, -1],
  #[0, 0, 0, 0, 0, 1, -2, 1]
]

private def indices : ℕ → Array ℕ
  | 0 => #[105, 110, 73, 105, 105, 73, 73, 73, 73, 1, 1, 1, 1, 1, 1, 1, 1, 73, 1, 105, 1, 1, 1, 105, 73, 73, 73, 105, 73, 73, 70, 105, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 73, 1, 1, 1, 1, 105, 1, 102, 1, 73, 1, 1, 73, 73, 70, 105, 73, 73, 73, 105]
  | 1 => #[105, 105, 73, 73, 73, 105, 110, 73, 1, 1, 1, 1, 1, 73, 1, 1, 105, 1, 1, 1, 105, 1, 73, 1, 105, 73, 73, 70, 105, 73, 73, 73, 1, 1, 1, 1, 1, 1, 1, 1, 1, 73, 1, 1, 1, 1, 1, 1, 102, 1, 73, 1, 1, 1, 105, 1, 105, 73, 73, 73, 105, 73, 73, 70]
  | 2 => #[73, 73, 105, 110, 73, 105, 105, 73, 1, 1, 73, 1, 1, 1, 1, 1, 1, 105, 1, 73, 1, 105, 1, 1, 70, 105, 73, 73, 73, 105, 73, 73, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 73, 1, 1, 1, 1, 105, 1, 102, 1, 73, 73, 105, 73, 73, 70, 105, 73, 73]
  | 3 => #[110, 73, 105, 105, 73, 73, 73, 105, 1, 1, 1, 1, 1, 1, 1, 73, 73, 1, 105, 1, 1, 1, 105, 1, 73, 73, 105, 73, 73, 70, 105, 73, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 73, 1, 1, 1, 1, 105, 1, 102, 1, 73, 1, 1, 1, 73, 70, 105, 73, 73, 73, 105, 73]
  | 4 => #[105, 73, 73, 73, 105, 110, 73, 105, 1, 1, 1, 1, 73, 1, 1, 1, 1, 1, 1, 105, 1, 73, 1, 105, 73, 73, 70, 105, 73, 73, 73, 105, 1, 1, 1, 1, 1, 1, 1, 1, 73, 1, 1, 1, 1, 1, 1, 1, 1, 73, 1, 1, 1, 105, 1, 102, 73, 73, 73, 105, 73, 73, 70, 105]
  | 5 => #[73, 105, 110, 73, 105, 105, 73, 73, 1, 73, 1, 1, 1, 1, 1, 1, 105, 1, 73, 1, 105, 1, 1, 1, 105, 73, 73, 73, 105, 73, 73, 70, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 73, 1, 1, 1, 1, 105, 1, 102, 1, 73, 1, 105, 73, 73, 70, 105, 73, 73, 73]
  | 6 => #[73, 105, 105, 73, 73, 73, 105, 110, 1, 1, 1, 1, 1, 1, 73, 1, 1, 105, 1, 1, 1, 105, 1, 73, 73, 105, 73, 73, 70, 105, 73, 73, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 73, 1, 1, 1, 1, 1, 1, 102, 1, 73, 1, 1, 1, 105, 70, 105, 73, 73, 73, 105, 73, 73]
  | 7 => #[73, 73, 73, 105, 110, 73, 105, 105, 1, 1, 1, 73, 1, 1, 1, 1, 1, 1, 105, 1, 73, 1, 105, 1, 73, 70, 105, 73, 73, 73, 105, 73, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 73, 73, 1, 1, 1, 105, 1, 102, 1, 73, 73, 105, 73, 73, 70, 105, 73]
  | 8 => #[93, 43, 111, 93, 43, 43, 43, 93, 93, 43, 111, 93, 43, 43, 43, 93, 93, 43, 111, 93, 43, 43, 43, 93, 93, 43, 111, 93, 43, 43, 43, 93, 93, 43, 111, 93, 43, 43, 43, 93, 93, 43, 111, 93, 43, 43, 43, 93, 93, 43, 111, 93, 43, 43, 43, 93, 93, 43, 111, 93, 43, 43, 43, 93]
  | 9 => #[93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111]
  | 10 => #[111, 0, 93, 93, 43, 0, 93, 93, 111, 0, 93, 93, 43, 0, 93, 93, 111, 0, 93, 93, 43, 0, 93, 93, 111, 0, 93, 93, 43, 0, 93, 93, 111, 0, 93, 93, 43, 0, 93, 93, 111, 0, 93, 93, 43, 0, 93, 93, 111, 0, 93, 93, 43, 0, 93, 93, 111, 0, 93, 93, 43, 0, 93, 93]
  | 11 => #[111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93]
  | 12 => #[4, 93, 111, 8, 0, 93, 0, 8, 4, 93, 111, 8, 0, 93, 0, 8, 4, 93, 111, 8, 0, 93, 0, 8, 4, 93, 111, 8, 0, 93, 0, 8, 4, 93, 111, 8, 0, 93, 0, 8, 4, 93, 111, 8, 0, 93, 0, 8, 4, 93, 111, 8, 0, 93, 0, 8, 4, 93, 111, 8, 0, 93, 0, 8]
  | 13 => #[93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111, 93, 0, 0, 111, 43, 0, 0, 111]
  | 14 => #[93, 0, 0, 93, 43, 0, 111, 93, 93, 0, 0, 93, 43, 0, 111, 93, 93, 0, 0, 93, 43, 0, 111, 93, 93, 0, 0, 93, 43, 0, 111, 93, 93, 0, 0, 93, 43, 0, 111, 93, 93, 0, 0, 93, 43, 0, 111, 93, 93, 0, 0, 93, 43, 0, 111, 93, 93, 0, 0, 93, 43, 0, 111, 93]
  | 15 => #[111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93, 111, 43, 43, 93, 43, 43, 43, 93]
  | _ => #[]

private def weights (neg : Bool) (first0 : ℕ) (idx : ℕ) (j : Fin 8) : ℤ :=
  let row := indices (if neg then 8 + first0 else first0)
  let v := relations.getD (row.getD idx 0) #[]
  v.getD j.val 0

private def threshold (w : ℤ) (b : ℕ) : ℤ := if w < 0 then upper b else 0

private def moment (w : Fin 8 → ℤ) := sum8 (fun j => binom2 j * w j)

private def slack (neg : Bool) (w : Fin 8 → ℤ) (b : Fin 8 → ℕ) :=
  sum8 (fun j => w j * (threshold (w j) (b j) - offset neg j))

private def certOk (neg : Bool) (first0 : Fin 8) (idx : Fin 64) : Bool :=
  let w := weights neg first0.val idx.val
  let b := sheets neg first0.val (idx.val / 8) (idx.val % 8)
  (sum8 w == 0) &&
  (sum8 (fun j => j.val * w j) == 0) &&
  ((List.finRange 8).any fun j => decide (w j < 0)) &&
  (((moment w).natAbs : ℤ) ≤ 15 * slack neg w b)

set_option maxHeartbeats 3000000 in
private theorem certs_ok (neg : Bool) (first0 : Fin 8) :
    (List.finRange 64).all (certOk neg first0) = true := by
  cases neg <;> fin_cases first0 <;> decide +kernel

private lemma farkas (neg : Bool) (b : Fin 8 → ℕ) (w : Fin 8 → ℤ) (a₀ a₁ a₂ : ℝ)
    (z : Fin 8 → ℝ)
    (hlo : ∀ j, 0 ≤ z j) (hhi : ∀ j, 768 * z j < (upper (b j) : ℝ))
    (hp : ∀ j, 768 * z j - (offset neg j : ℝ) = a₀ + (j.val : ℝ) * a₁ + (binom2 j : ℝ) * a₂)
    (hm₀ : sum8 w = 0) (hm₁ : sum8 (fun j => j.val * w j) = 0)
    (hneg : ∃ j, w j < 0)
    (hslack : ((moment w).natAbs : ℤ) ≤ 15 * slack neg w b) : 1/15 < |a₂| := by
  simp only [sum8_eq] at hm₀ hm₁
  have r₀ : ∑ j, (w j : ℝ) = 0 := by exact_mod_cast hm₀
  have r₁ : ∑ j, (j.val : ℝ) * (w j : ℝ) = 0 := by exact_mod_cast hm₁
  have r₂ : ∑ j, (binom2 j : ℝ) * (w j : ℝ) = (moment w : ℝ) := by
    unfold moment
    rw [sum8_eq]
    push_cast
    rfl
  have hS : (slack neg w b : ℝ) =
      ∑ j, (w j : ℝ) * ((threshold (w j) (b j) : ℝ) - (offset neg j : ℝ)) := by
    unfold slack
    rw [sum8_eq]
    push_cast
    rfl
  have hP : ∑ j, (w j : ℝ) * (768 * z j - (offset neg j : ℝ)) =
      a₂ * (moment w : ℝ) := by
    calc
      _ = ∑ j, (a₀ * (w j : ℝ) + a₁ * ((j.val : ℝ) * (w j : ℝ)) +
          a₂ * ((binom2 j : ℝ) * (w j : ℝ))) := by
        refine sum_congr rfl fun j _ => ?_
        rw [hp j]
        ring
      _ = _ := by simp only [sum_add_distrib, ← mul_sum, r₀, r₁, r₂, mul_zero, zero_add]
  have hLT (j : Fin 8) (h : w j < 0) :
      (w j : ℝ) * ((threshold (w j) (b j) : ℝ) - (offset neg j : ℝ)) <
        (w j : ℝ) * (768 * z j - (offset neg j : ℝ)) := by
    apply mul_lt_mul_of_neg_left _ (by exact_mod_cast h)
    simp only [threshold, if_pos h]
    linarith [hhi j]
  have hsum : (∑ j, (w j : ℝ) * ((threshold (w j) (b j) : ℝ) - (offset neg j : ℝ))) <
      ∑ j, (w j : ℝ) * (768 * z j - (offset neg j : ℝ)) := by
    apply Finset.sum_lt_sum
    · intro j _
      by_cases h : w j < 0
      · exact (hLT j h).le
      · apply mul_le_mul_of_nonneg_left _ (by exact_mod_cast le_of_not_gt h)
        simp only [threshold, if_neg h, Int.cast_zero]
        linarith [hlo j]
    · obtain ⟨j, hj⟩ := hneg
      exact ⟨j, mem_univ j, hLT j hj⟩
  rw [← hS, hP] at hsum
  have hS' : |(moment w : ℝ)| ≤ 15 * (slack neg w b : ℝ) := by
    rw [Int.natCast_natAbs] at hslack
    have hcast := (Int.cast_le (R := ℝ)).mpr hslack
    simpa only [Int.cast_mul, Int.cast_ofNat, Int.cast_abs] using hcast
  by_contra! hn
  have hbound : a₂ * (moment w : ℝ) ≤ (1/15 : ℝ) * |(moment w : ℝ)| := calc
    _ ≤ |a₂ * (moment w : ℝ)| := le_abs_self _
    _ = _ * _ := abs_mul _ _
    _ ≤ _ := mul_le_mul_of_nonneg_right hn (abs_nonneg _)
  linarith

private lemma fit (z : Fin 8 → ℝ) (h : ∀ j, third z j = 0) (j : Fin 8) :
    z j = z 0 + (j.val : ℝ) * (z 1 - z 0) + (binom2 j : ℝ) * (z 2 - 2*z 1 + z 0) := by
  have d₀ := h 0
  have d₁ := h 1
  have d₂ := h 2
  have d₃ := h 3
  have d₄ := h 4
  change z 3 - 3*z 2 + 3*z 1 - z 0 = 0 at d₀
  change z 4 - 3*z 3 + 3*z 2 - z 1 = 0 at d₁
  change z 5 - 3*z 4 + 3*z 3 - z 2 = 0 at d₂
  change z 6 - 3*z 5 + 3*z 4 - z 3 = 0 at d₃
  change z 7 - 3*z 6 + 3*z 5 - z 4 = 0 at d₄
  match j with
  | ⟨0, h⟩ =>
    have hj : (⟨0, h⟩ : Fin 8) = 0 := Fin.ext rfl
    rw [hj]
    norm_num [binom2]
  | ⟨1, h⟩ =>
    have hj : (⟨1, h⟩ : Fin 8) = 1 := Fin.ext rfl
    rw [hj]
    norm_num [binom2]
  | ⟨2, h⟩ =>
    have hj : (⟨2, h⟩ : Fin 8) = 2 := Fin.ext rfl
    rw [hj]
    norm_num [binom2]
    linarith
  | ⟨3, h⟩ =>
    have hj : (⟨3, h⟩ : Fin 8) = 3 := Fin.ext rfl
    rw [hj]
    norm_num [binom2]
    linarith
  | ⟨4, h⟩ =>
    have hj : (⟨4, h⟩ : Fin 8) = 4 := Fin.ext rfl
    rw [hj]
    norm_num [binom2]
    linarith
  | ⟨5, h⟩ =>
    have hj : (⟨5, h⟩ : Fin 8) = 5 := Fin.ext rfl
    rw [hj]
    norm_num [binom2]
    linarith
  | ⟨6, h⟩ =>
    have hj : (⟨6, h⟩ : Fin 8) = 6 := Fin.ext rfl
    rw [hj]
    norm_num [binom2]
    linarith
  | ⟨7, h⟩ =>
    have hj : (⟨7, h⟩ : Fin 8) = 7 := Fin.ext rfl
    rw [hj]
    norm_num [binom2]
    linarith

private lemma gap_value (neg : Bool) (z : Fin 8 → ℝ)
    (y : Fin 8 → ℝ) (hy : ∀ j, y j = 768*z j - (offset neg j : ℝ))
    (hq : ∀ j, third y j = 0) :
    fourth (fun j => (z j)^2) = 48*((y 2 - 2*y 1 + y 0)/768)^2 := by
  have hz (j : Fin 8) : z j = (y j + (offset neg j : ℝ))/768 := by linarith [hy j]
  dsimp [fourth]
  rw [hz 0, hz 1, hz 2, hz 3, hz 4, hz 5, hz 6, hz 7]
  rw [fit y hq 3, fit y hq 4, fit y hq 5, fit y hq 6, fit y hq 7]
  cases neg <;> norm_num [offset, binom2] <;> ring

private lemma gap_lifted (z : Fin 8 → ℝ) (hq : ∀ j, third z j = 0) :
    fourth (fun j => (z j)^2) = 48*(z 2 - 2*z 1 + z 0)^2 := by
  dsimp [fourth]
  rw [fit z hq 3, fit z hq 4, fit z hq 5, fit z hq 6, fit z hq 7]
  norm_num [binom2]
  ring

private lemma alternating_gap (neg : Bool) (z : Fin 8 → ℝ) (b : Fin 8 → ℕ)
    (hb : ∀ j, b j < 8) (hlo : ∀ j, 0 ≤ z j)
    (hhi : ∀ j, 768 * z j < (upper (b j) : ℝ))
    (hd : ∀ j, third z j = (defect neg j.val : ℝ))
    (hr : ∀ j : Fin 5, b ⟨j.val+3, by omega⟩ =
        step (b ⟨j.val+2, by omega⟩) (b ⟨j.val+1, by omega⟩) (b ⟨j.val, by omega⟩)
          (defect neg j.val)) :
    1/2764800 < fourth (fun j => (z j)^2) := by
  let y (j : Fin 8) := 768 * z j - (offset neg j : ℝ)
  have hq : ∀ j, third y j = 0 := by
    intro j
    cases neg <;> match j with
      | ⟨0, _⟩ =>
        have hh := hd ⟨0, by decide⟩
        change z 3 - 3*z 2 + 3*z 1 - z 0 = _ at hh
        change y 3 - 3*y 2 + 3*y 1 - y 0 = 0
        norm_num [defect] at hh
        norm_num [y, offset]
        linarith
      | ⟨1, _⟩ =>
        have hh := hd ⟨1, by decide⟩
        change z 4 - 3*z 3 + 3*z 2 - z 1 = _ at hh
        change y 4 - 3*y 3 + 3*y 2 - y 1 = 0
        norm_num [defect] at hh
        norm_num [y, offset]
        linarith
      | ⟨2, _⟩ =>
        have hh := hd ⟨2, by decide⟩
        change z 5 - 3*z 4 + 3*z 3 - z 2 = _ at hh
        change y 5 - 3*y 4 + 3*y 3 - y 2 = 0
        norm_num [defect] at hh
        norm_num [y, offset]
        linarith
      | ⟨3, _⟩ =>
        have hh := hd ⟨3, by decide⟩
        change z 6 - 3*z 5 + 3*z 4 - z 3 = _ at hh
        change y 6 - 3*y 5 + 3*y 4 - y 3 = 0
        norm_num [defect] at hh
        norm_num [y, offset]
        linarith
      | ⟨4, _⟩ =>
        have hh := hd ⟨4, by decide⟩
        change z 7 - 3*z 6 + 3*z 5 - z 4 = _ at hh
        change y 7 - 3*y 6 + 3*y 5 - y 4 = 0
        norm_num [defect] at hh
        norm_num [y, offset]
        linarith
  have hsheet (j : Fin 8) : b j = sheets neg (b 0) (b 1) (b 2) j := by
    have r₀ := hr 0
    change b 3 = step (b 2) (b 1) (b 0) (defect neg 0) at r₀
    have r₁ := hr 1
    change b 4 = step (b 3) (b 2) (b 1) (defect neg 1) at r₁
    have r₂ := hr 2
    change b 5 = step (b 4) (b 3) (b 2) (defect neg 2) at r₂
    have r₃ := hr 3
    change b 6 = step (b 5) (b 4) (b 3) (defect neg 3) at r₃
    have r₄ := hr 4
    change b 7 = step (b 6) (b 5) (b 4) (defect neg 4) at r₄
    match j with
    | ⟨0, _⟩ => rfl
    | ⟨1, _⟩ => rfl
    | ⟨2, _⟩ => rfl
    | ⟨3, _⟩ => exact r₀
    | ⟨4, _⟩ => rw [r₀] at r₁; exact r₁
    | ⟨5, _⟩ => rw [r₁, r₀] at r₂; exact r₂
    | ⟨6, _⟩ => rw [r₂, r₁, r₀] at r₃; exact r₃
    | ⟨7, _⟩ => rw [r₃, r₂, r₁, r₀] at r₄; exact r₄
  let p : Fin 8 := ⟨b 0, hb 0⟩
  have hb₁ := hb 1
  have hb₂ := hb 2
  let i : Fin 64 := ⟨8*b 1+b 2, by omega⟩
  have h₁ : i.val / 8 = b 1 := by dsimp [i]; omega
  have h₂ : i.val % 8 = b 2 := by dsimp [i]; omega
  have hc := List.all_eq_true.mp (certs_ok neg p) i (List.mem_finRange i)
  simp only [certOk, h₁, h₂, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
  obtain ⟨⟨⟨hm₀, hm₁⟩, hn⟩, hs⟩ := hc
  let w := weights neg p.val i.val
  have hneg : ∃ j, w j < 0 := by
    obtain ⟨j, _, hj⟩ := List.any_eq_true.mp hn
    exact ⟨j, of_decide_eq_true hj⟩
  have heq : b = sheets neg (b 0) (b 1) (b 2) := funext hsheet
  have hs' : ((moment w).natAbs : ℤ) ≤ 15 * slack neg w b := by
    calc
      _ ≤ 15 * slack neg w (sheets neg (b 0) (b 1) (b 2)) := hs
      _ = _ := congrArg (fun b' => 15 * slack neg w b') heq.symm
  have hgap := farkas neg b w (y 0) (y 1 - y 0) (y 2 - 2*y 1 + y 0)
    z hlo hhi (fit y hq) hm₀ hm₁ hneg hs'
  rw [gap_value neg z y (fun _ => rfl) hq]
  have hsq : (1/15 : ℝ)^2 < (y 2 - 2*y 1 + y 0)^2 := by
    rw [← sq_abs (y 2 - 2*y 1 + y 0)]
    exact (sq_lt_sq₀ (by norm_num) (abs_nonneg _)).2 hgap
  rw [div_pow]
  nlinarith only [hsq]


/-- On the eight-sheet block the mixed fourth difference has a uniform gap
for every nonlifting input, and is a positive multiple of the squared
second difference for every lifting input. -/
theorem quadratic_eight_potential (x : Fin 8 → ℝ)
    (hS : ∀ i, QuadBlock1711_6144 (x i)) (hq : IsQuadModOne8 x) :
    1 / 2764800 < fourth (fun j => (res (x j))^2) ∨
      ((∀ j, third (fun i => res (x i)) j = 0) ∧
        fourth (fun j => (res (x j))^2) = 48 * (res (x 2) - 2 * res (x 1) + res (x 0))^2) := by
  let z : Fin 8 → ℝ := fun i => res (x i)
  let m : Fin 8 → ℤ := fun i => ⌊8 * x i⌋
  let b : Fin 8 → ℕ := fun i => (m i % 8).toNat
  have hm_eq : ∀ i : Fin 8, 8 * x i = (m i : ℝ) + z i := fun i => by
    dsimp [m, z, res]
    linarith [Int.fract_add_floor (8 * x i)]
  have hz_lo : ∀ i : Fin 8, 0 ≤ z i := fun i => Int.fract_nonneg (8 * x i)
  have hz_hi : ∀ i : Fin 8, 768 * z i < (upper (b i) : ℝ) := fun i => hS i
  have hz_lt13 : ∀ i : Fin 8, z i < 1/3 := fun i => res_lt (x i) (hS i)
  have hb_lt : ∀ i : Fin 8, b i < 8 := fun i => by
    dsimp [b]
    have h0 : 0 ≤ m i % 8 := Int.emod_nonneg _ (by norm_num)
    have h1 : m i % 8 < 8 := Int.emod_lt_of_pos _ (by norm_num)
    omega
  have hb_cast : ∀ i : Fin 8, (b i : ℤ) = m i % 8 := fun i => by
    dsimp [b]
    have h0 : 0 ≤ m i % 8 := Int.emod_nonneg _ (by norm_num)
    omega
  have hk_exists : ∀ j : Fin 5, ∃ k : ℤ,
      z ⟨j.1 + 3, by omega⟩ - 3 * z ⟨j.1 + 2, by omega⟩ +
        3 * z ⟨j.1 + 1, by omega⟩ - z ⟨j.1, by omega⟩ = (k : ℝ) ∧
      (8 ∣ (m ⟨j.1 + 3, by omega⟩ - 3 * m ⟨j.1 + 2, by omega⟩ +
        3 * m ⟨j.1 + 1, by omega⟩ - m ⟨j.1, by omega⟩ + k)) := by
    intro j
    obtain ⟨q, hq⟩ := hq j
    unfold third at hq
    refine ⟨8 * q - (m ⟨j.1 + 3, by omega⟩ - 3 * m ⟨j.1 + 2, by omega⟩ +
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
          (b ⟨j.1, by omega⟩ : ℤ) - k j) % 8).toNat := by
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
  · have hz : ∀ j, third z j = 0 := by
      intro j
      unfold third
      rw [hk_eq j, hzero j]
      norm_num
    exact Or.inr ⟨hz, gap_lifted z hz⟩
  · left
    apply alternating_gap false z b hb_lt hz_lo hz_hi
    · intro j
      unfold third
      rw [hk_eq j, hpos j]
      rfl
    · intro j
      simp [step, hb_rec_of j, hpos j, defect]
  · left
    apply alternating_gap true z b hb_lt hz_lo hz_hi
    · intro j
      unfold third
      rw [hk_eq j, hneg j]
      rfl
    · intro j
      simp [step, hb_rec_of j, hneg j, defect]

/-- The sum of the eight rescaled sheet widths. -/
theorem eight_block_density :
    (∑ b : Fin 8, (upper b.val : ℝ) / 6144) = (1711/6144 : ℝ) := by
  norm_num [Fin.sum_univ_eight, upper, caps, Array.getD]

end Erdos142QuadraticEightRefined

#print axioms Erdos142QuadraticEightRefined.affine_lift_three
#print axioms Erdos142QuadraticEightRefined.quadratic_eight_potential
#print axioms Erdos142QuadraticEightRefined.eight_block_density
