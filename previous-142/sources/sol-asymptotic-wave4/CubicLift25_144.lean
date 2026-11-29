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
# A two-sheet cubic lifting block for nine or more terms

The fourth difference of the doubled residue is zero or alternates between
one and minus one. In the alternating case the sheets change by one after
four steps. Exact integer Farkas certificates exclude those patterns.
-/

namespace Erdos142CubicWaveFour

open Finset
open scoped BigOperators

noncomputable def res (x : ℝ) : ℝ := Int.fract (2*x)

def cap (sheet : ℕ) : ℤ := if sheet = 0 then 16 else 9

def CubicBlock25_144 (x : ℝ) : Prop := 72 * res x < (cap (⌊2*x⌋ % 2).toNat : ℝ)

noncomputable def fourth (z : Fin 9 → ℝ) (j : Fin 5) : ℝ :=
  z ⟨j.val+4, by omega⟩ - 4*z ⟨j.val+3, by omega⟩ + 6*z ⟨j.val+2, by omega⟩ -
    4*z ⟨j.val+1, by omega⟩ + z ⟨j.val, by omega⟩

def IsCubicModOne (x : Fin 9 → ℝ) : Prop := ∀ j, ∃ h : ℤ, fourth x j = (h : ℝ)

private def phase (neg : Bool) (j : ℕ) : ℤ :=
  if neg then -((-1 : ℤ)^j) else (-1 : ℤ)^j

private def offset (neg : Bool) (j : Fin 9) : ℤ :=
  if (j.val % 2 == 1) == neg then 9 else 0

private def sheets (a b c d : ℕ) : Fin 9 → ℕ
  | ⟨0, _⟩ => a
  | ⟨1, _⟩ => b
  | ⟨2, _⟩ => c
  | ⟨3, _⟩ => d
  | ⟨4, _⟩ => 1-a
  | ⟨5, _⟩ => 1-b
  | ⟨6, _⟩ => 1-c
  | ⟨7, _⟩ => 1-d
  | ⟨8, _⟩ => a

private def coeffs : Array (Array ℤ) := #[
  #[1, 0, 0, 0, 0, -56, 140, -120, 35],
  #[1, 0, 0, -20, 45, -36, 10, 0, 0],
  #[15, -40, 28, 0, 0, 0, 0, -8, 5],
  #[1, -4, 6, -4, 1, 0, 0, 0, 0],
  #[0, 1, 0, 0, -20, 45, -36, 10, 0],
  #[0, 1, -4, 6, -4, 1, 0, 0, 0],
  #[-5, 8, 0, 0, 0, 0, -28, 40, -15],
  #[-35, 120, -140, 56, 0, 0, 0, 0, -1]
]

private def choices : Array ℕ := #[4, 4, 5, 5, 4, 4, 5, 5, 6, 6, 7, 7, 6, 6, 7, 7, 0, 1, 0, 1, 2, 3, 2, 3, 0, 1, 0, 1, 2, 3, 2, 3]

private def w (r : ℕ) (i : Fin 9) : ℤ := (coeffs.getD r #[]).getD i.val 0

private def tip (w : ℤ) (b : ℕ) : ℤ := if w < 0 then cap b else 0

private def certOk (neg : Bool) (s : Fin 16) : Bool :=
  let r := choices.getD ((if neg then 16 else 0) + s.val) 0
  let b := sheets (s.val / 8) (s.val / 4 % 2) (s.val / 2 % 2) (s.val % 2)
  (r < 8) && ((List.finRange 9).any fun j => decide (w r j < 0)) &&
  (0 ≤ ∑ j, w r j * (tip (w r j) (b j) - offset neg j))

private lemma certs_ok (neg : Bool) : (List.finRange 16).all (certOk neg) = true := by
  cases neg <;> decide +kernel

private lemma cancellation (y : Fin 9 → ℝ) (h : ∀ j, fourth y j = 0)
    (r : Fin 8) : ∑ j, (w r.val j : ℝ) * y j = 0 := by
  have sum9 (f : Fin 9 → ℝ) : (∑ j, f j) = f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 := by
    rw [Fin.sum_univ_succ, Fin.sum_univ_eight]
    change f 0 + (f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8) = _
    ring
  have d0 := h 0
  change y 4 - 4*y 3 + 6*y 2 - 4*y 1 + y 0 = 0 at d0
  have d1 := h 1
  change y 5 - 4*y 4 + 6*y 3 - 4*y 2 + y 1 = 0 at d1
  have d2 := h 2
  change y 6 - 4*y 5 + 6*y 4 - 4*y 3 + y 2 = 0 at d2
  have d3 := h 3
  change y 7 - 4*y 6 + 6*y 5 - 4*y 4 + y 3 = 0 at d3
  have d4 := h 4
  change y 8 - 4*y 7 + 6*y 6 - 4*y 5 + y 4 = 0 at d4
  rw [sum9]
  fin_cases r <;> norm_num [w, coeffs, Array.getD] <;> linarith

private lemma infeasible (neg : Bool) (z : Fin 9 → ℝ) (b : Fin 9 → ℕ)
    (hpos : ∀ j, 0 ≤ z j) (hcap : ∀ j, 72*z j < (cap (b j) : ℝ))
    (hb : ∀ j, b j < 2)
    (hd : ∀ j, fourth z j = (phase neg j.val : ℝ))
    (hr : ∀ j : Fin 5, b ⟨j.val+4, by omega⟩ = 1-b ⟨j.val, by omega⟩) : False := by
  let y (j : Fin 9) := 72*z j - (offset neg j : ℝ)
  have hq : ∀ j, fourth y j = 0 := by
    intro j
    cases neg <;> match j with
      | ⟨0, _⟩ =>
        have he := hd 0
        change z 4 - 4*z 3 + 6*z 2 - 4*z 1 + z 0 = _ at he
        change y 4 - 4*y 3 + 6*y 2 - 4*y 1 + y 0 = 0
        norm_num [phase] at he
        norm_num [y, offset]
        linarith
      | ⟨1, _⟩ =>
        have he := hd 1
        change z 5 - 4*z 4 + 6*z 3 - 4*z 2 + z 1 = _ at he
        change y 5 - 4*y 4 + 6*y 3 - 4*y 2 + y 1 = 0
        norm_num [phase] at he
        norm_num [y, offset]
        linarith
      | ⟨2, _⟩ =>
        have he := hd 2
        change z 6 - 4*z 5 + 6*z 4 - 4*z 3 + z 2 = _ at he
        change y 6 - 4*y 5 + 6*y 4 - 4*y 3 + y 2 = 0
        norm_num [phase] at he
        norm_num [y, offset]
        linarith
      | ⟨3, _⟩ =>
        have he := hd 3
        change z 7 - 4*z 6 + 6*z 5 - 4*z 4 + z 3 = _ at he
        change y 7 - 4*y 6 + 6*y 5 - 4*y 4 + y 3 = 0
        norm_num [phase] at he
        norm_num [y, offset]
        linarith
      | ⟨4, _⟩ =>
        have he := hd 4
        change z 8 - 4*z 7 + 6*z 6 - 4*z 5 + z 4 = _ at he
        change y 8 - 4*y 7 + 6*y 6 - 4*y 5 + y 4 = 0
        norm_num [phase] at he
        norm_num [y, offset]
        linarith
  have hs : b = sheets (b 0) (b 1) (b 2) (b 3) := by
    funext j
    have e0 := hr 0
    change b 4 = 1-b 0 at e0
    have e1 := hr 1
    change b 5 = 1-b 1 at e1
    have e2 := hr 2
    change b 6 = 1-b 2 at e2
    have e3 := hr 3
    change b 7 = 1-b 3 at e3
    have e4 := hr 4
    change b 8 = 1-b 4 at e4
    match j with
    | ⟨0, _⟩ => rfl
    | ⟨1, _⟩ => rfl
    | ⟨2, _⟩ => rfl
    | ⟨3, _⟩ => rfl
    | ⟨4, _⟩ => exact e0
    | ⟨5, _⟩ => exact e1
    | ⟨6, _⟩ => exact e2
    | ⟨7, _⟩ => exact e3
    | ⟨8, _⟩ => rw [e0] at e4; have h := hb 0; change b 8 = b 0; omega
  have b₀ := hb 0
  have b₁ := hb 1
  have b₂ := hb 2
  have b₃ := hb 3
  let s : Fin 16 := ⟨8*b 0 + 4*b 1 + 2*b 2 + b 3, by omega⟩
  have hs₀ : s.val / 8 = b 0 := by dsimp [s]; omega
  have hs₁ : s.val / 4 % 2 = b 1 := by dsimp [s]; omega
  have hs₂ : s.val / 2 % 2 = b 2 := by dsimp [s]; omega
  have hs₃ : s.val % 2 = b 3 := by dsimp [s]; omega
  have hc := List.all_eq_true.mp (certs_ok neg) s (List.mem_finRange s)
  simp only [certOk, hs₀, hs₁, hs₂, hs₃, Bool.and_eq_true, decide_eq_true_eq] at hc
  obtain ⟨⟨hrlt, hn⟩, hl⟩ := hc
  let r : Fin 8 := ⟨choices.getD ((if neg then 16 else 0) + s.val) 0, hrlt⟩
  have hneg : ∃ j, w r.val j < 0 := by
    obtain ⟨j, _, hj⟩ := List.any_eq_true.mp hn
    exact ⟨j, of_decide_eq_true hj⟩
  have hLS : 0 ≤ ∑ j, (w r.val j : ℝ) * ((tip (w r.val j) (b j) : ℝ) - (offset neg j : ℝ)) := by
    have hI : 0 ≤ ∑ j, w r.val j * (tip (w r.val j) (b j) - offset neg j) := by rw [hs]; exact hl
    exact_mod_cast hI
  have hlti (j : Fin 9) (hj : w r.val j < 0) :
      (w r.val j : ℝ) * ((tip (w r.val j) (b j) : ℝ) - (offset neg j : ℝ)) <
        (w r.val j : ℝ) * y j := by
    apply mul_lt_mul_of_neg_left _ (by exact_mod_cast hj)
    simp only [tip, if_pos hj, y]
    linarith [hcap j]
  have hlt : (∑ j, (w r.val j : ℝ) * ((tip (w r.val j) (b j) : ℝ) - (offset neg j : ℝ))) <
      ∑ j, (w r.val j : ℝ) * y j := by
    apply Finset.sum_lt_sum
    · intro j _
      by_cases h : w r.val j < 0
      · exact (hlti j h).le
      · apply mul_le_mul_of_nonneg_left _ (by exact_mod_cast le_of_not_gt h)
        simp only [tip, if_neg h, Int.cast_zero, y]
        linarith [hpos j]
    · obtain ⟨j, hj⟩ := hneg
      exact ⟨j, mem_univ j, hlti j hj⟩
  linarith [cancellation y hq r]

set_option maxHeartbeats 2000000 in
/-- The block lifts every nine-term modular cubic to a real cubic. -/
theorem cubic_lift_nine (x : Fin 9 → ℝ) (hb : ∀ j, CubicBlock25_144 (x j))
    (hq : IsCubicModOne x) : ∀ j, fourth (fun i => res (x i)) j = 0 := by
  let z (j : Fin 9) := res (x j)
  let m (j : Fin 9) := ⌊2*x j⌋
  let b (j : Fin 9) := (m j % 2).toNat
  have hb₂ (j : Fin 9) : b j < 2 := by
    have h := Int.emod_lt_of_pos (m j) (by decide : (0 : ℤ) < 2)
    dsimp [b]
    omega
  have hbI (j : Fin 9) : (b j : ℤ) = m j % 2 := by
    have h := Int.emod_nonneg (m j) (by decide : (2 : ℤ) ≠ 0)
    dsimp [b]
    omega
  have hpos (j : Fin 9) : 0 ≤ z j := Int.fract_nonneg _
  have hcap (j : Fin 9) : 72*z j < (cap (b j) : ℝ) := hb j
  have hup (j : Fin 9) : z j < 2/9 := by
    have h : cap (b j) ≤ 16 := by unfold cap; split <;> omega
    have h' : (cap (b j) : ℝ) ≤ 16 := by exact_mod_cast h
    linarith [hcap j]
  have hm (j : Fin 9) : 2*x j = (m j : ℝ)+z j := by
    dsimp [m, z, res]
    linarith [Int.fract_add_floor (2*x j)]
  let f (j : Fin 5) : ℤ :=
    m ⟨j.val+4, by omega⟩ - 4*m ⟨j.val+3, by omega⟩ + 6*m ⟨j.val+2, by omega⟩ -
      4*m ⟨j.val+1, by omega⟩ + m ⟨j.val, by omega⟩
  have hk' (j : Fin 5) : ∃ k : ℤ, fourth z j = (k : ℝ) ∧ (2 ∣ f j + k) := by
    obtain ⟨g, hg⟩ := hq j
    refine ⟨2*g-f j, ?_, ⟨g, by ring⟩⟩
    dsimp [f, fourth] at hg ⊢
    push_cast
    linarith [hm ⟨j.val, by omega⟩, hm ⟨j.val+1, by omega⟩, hm ⟨j.val+2, by omega⟩,
      hm ⟨j.val+3, by omega⟩, hm ⟨j.val+4, by omega⟩]
  choose k hk hdiv using hk'
  have hband (j : Fin 5) : -1 ≤ k j ∧ k j ≤ 1 := by
    have s := hk j
    unfold fourth at s
    have lo : (-2 : ℝ) < (k j : ℝ) := by
      linarith [hpos ⟨j.val, by omega⟩, hpos ⟨j.val+2, by omega⟩, hpos ⟨j.val+4, by omega⟩,
        hup ⟨j.val+1, by omega⟩, hup ⟨j.val+3, by omega⟩]
    have hi : (k j : ℝ) < 2 := by
      linarith [hup ⟨j.val, by omega⟩, hup ⟨j.val+2, by omega⟩, hup ⟨j.val+4, by omega⟩,
        hpos ⟨j.val+1, by omega⟩, hpos ⟨j.val+3, by omega⟩]
    have il : (-2 : ℤ) < k j := by exact_mod_cast lo
    have iu : k j < 2 := by exact_mod_cast hi
    omega
  have e0 := hk 0
  change z 4 - 4*z 3 + 6*z 2 - 4*z 1 + z 0 = (k 0 : ℝ) at e0
  have b0 := hband 0
  have e1 := hk 1
  change z 5 - 4*z 4 + 6*z 3 - 4*z 2 + z 1 = (k 1 : ℝ) at e1
  have b1 := hband 1
  have e2 := hk 2
  change z 6 - 4*z 5 + 6*z 4 - 4*z 3 + z 2 = (k 2 : ℝ) at e2
  have b2 := hband 2
  have e3 := hk 3
  change z 7 - 4*z 6 + 6*z 5 - 4*z 4 + z 3 = (k 3 : ℝ) at e3
  have b3 := hband 3
  have e4 := hk 4
  change z 8 - 4*z 7 + 6*z 6 - 4*z 5 + z 4 = (k 4 : ℝ) at e4
  have b4 := hband 4
  have cut0 : (-512 : ℤ) < 72*((9)*(k 0 : ℤ) + (20)*(k 1 : ℤ) + (26)*(k 2 : ℤ) + (20)*(k 3 : ℤ) + (9)*(k 4 : ℤ)) := by
    have h : (-512 : ℝ) < 72*((9)*(k 0 : ℝ) + (20)*(k 1 : ℝ) + (26)*(k 2 : ℝ) + (20)*(k 3 : ℝ) + (9)*(k 4 : ℝ)) := by
      linarith only [e0, e1, e2, e3, e4, hpos 0, hup 1, hpos 4, hup 7, hpos 8]
    exact_mod_cast h
  have cut1 : (-128 : ℤ) < 72*((-1)*(k 0 : ℤ) + (-4)*(k 1 : ℤ) + (-6)*(k 2 : ℤ) + (-4)*(k 3 : ℤ) + (-1)*(k 4 : ℤ)) := by
    have h : (-128 : ℝ) < 72*((-1)*(k 0 : ℝ) + (-4)*(k 1 : ℝ) + (-6)*(k 2 : ℝ) + (-4)*(k 3 : ℝ) + (-1)*(k 4 : ℝ)) := by
      linarith only [e0, e1, e2, e3, e4, hup 0, hpos 2, hup 4, hpos 6, hup 8]
    exact_mod_cast h
  have cut2 : (-352 : ℤ) < 72*((-1)*(k 0 : ℤ) + (-4)*(k 1 : ℤ) + (-10)*(k 2 : ℤ) + (-13)*(k 3 : ℤ) + (-7)*(k 4 : ℤ)) := by
    have h : (-352 : ℝ) < 72*((-1)*(k 0 : ℝ) + (-4)*(k 1 : ℝ) + (-10)*(k 2 : ℝ) + (-13)*(k 3 : ℝ) + (-7)*(k 4 : ℝ)) := by
      linarith only [e0, e1, e2, e3, e4, hup 0, hpos 3, hup 5, hpos 7, hup 8]
    exact_mod_cast h
  have cut3 : (-288 : ℤ) < 72*((-4)*(k 0 : ℤ) + (-7)*(k 1 : ℤ) + (-4)*(k 2 : ℤ)) := by
    have h : (-288 : ℝ) < 72*((-4)*(k 0 : ℝ) + (-7)*(k 1 : ℝ) + (-4)*(k 2 : ℝ)) := by
      linarith only [e0, e1, e2, hup 0, hpos 1, hup 3, hpos 5, hup 6]
    exact_mod_cast h
  have cut4 : (-128 : ℤ) < 72*((1)*(k 0 : ℤ) + (4)*(k 1 : ℤ) + (6)*(k 2 : ℤ) + (4)*(k 3 : ℤ) + (1)*(k 4 : ℤ)) := by
    have h : (-128 : ℝ) < 72*((1)*(k 0 : ℝ) + (4)*(k 1 : ℝ) + (6)*(k 2 : ℝ) + (4)*(k 3 : ℝ) + (1)*(k 4 : ℝ)) := by
      linarith only [e0, e1, e2, e3, e4, hpos 0, hup 2, hpos 4, hup 6, hpos 8]
    exact_mod_cast h
  have cut5 : (-432 : ℤ) < 72*((2)*(k 2 : ℤ) + (8)*(k 3 : ℤ) + (5)*(k 4 : ℤ)) := by
    have h : (-432 : ℝ) < 72*((2)*(k 2 : ℝ) + (8)*(k 3 : ℝ) + (5)*(k 4 : ℝ)) := by
      linarith only [e2, e3, e4, hpos 2, hup 4, hpos 5, hup 7, hpos 8]
    exact_mod_cast h
  have cut6 : (-432 : ℤ) < 72*((5)*(k 0 : ℤ) + (8)*(k 1 : ℤ) + (2)*(k 2 : ℤ)) := by
    have h : (-432 : ℝ) < 72*((5)*(k 0 : ℝ) + (8)*(k 1 : ℝ) + (2)*(k 2 : ℝ)) := by
      linarith only [e0, e1, e2, hpos 0, hup 1, hpos 3, hup 4, hpos 6]
    exact_mod_cast h
  have cut7 : (-432 : ℤ) < 72*((-5)*(k 0 : ℤ) + (-8)*(k 1 : ℤ) + (-2)*(k 2 : ℤ)) := by
    have h : (-432 : ℝ) < 72*((-5)*(k 0 : ℝ) + (-8)*(k 1 : ℝ) + (-2)*(k 2 : ℝ)) := by
      linarith only [e0, e1, e2, hup 0, hpos 1, hup 3, hpos 4, hup 6]
    exact_mod_cast h
  have cut8 : (-432 : ℤ) < 72*((-2)*(k 0 : ℤ) + (-8)*(k 1 : ℤ) + (-5)*(k 2 : ℤ)) := by
    have h : (-432 : ℝ) < 72*((-2)*(k 0 : ℝ) + (-8)*(k 1 : ℝ) + (-5)*(k 2 : ℝ)) := by
      linarith only [e0, e1, e2, hup 0, hpos 2, hup 3, hpos 5, hup 6]
    exact_mod_cast h
  have cut9 : (-432 : ℤ) < 72*((2)*(k 0 : ℤ) + (8)*(k 1 : ℤ) + (5)*(k 2 : ℤ)) := by
    have h : (-432 : ℝ) < 72*((2)*(k 0 : ℝ) + (8)*(k 1 : ℝ) + (5)*(k 2 : ℝ)) := by
      linarith only [e0, e1, e2, hpos 0, hup 2, hpos 3, hup 5, hpos 6]
    exact_mod_cast h
  have cut10 : (-432 : ℤ) < 72*((5)*(k 1 : ℤ) + (8)*(k 2 : ℤ) + (2)*(k 3 : ℤ)) := by
    have h : (-432 : ℝ) < 72*((5)*(k 1 : ℝ) + (8)*(k 2 : ℝ) + (2)*(k 3 : ℝ)) := by
      linarith only [e1, e2, e3, hpos 1, hup 2, hpos 4, hup 5, hpos 7]
    exact_mod_cast h
  have ha : k 0+k 1=0 ∧ k 1+k 2=0 ∧ k 2+k 3=0 ∧ k 3+k 4=0 := by
    have first : k 0 = -1 ∨ k 0 = 0 ∨ k 0 = 1 := by omega
    have next : k 1 = -1 ∨ k 1 = 0 ∨ k 1 = 1 := by omega
    have mid : k 2 = -1 ∨ k 2 = 0 ∨ k 2 = 1 := by omega
    have last : k 3 = -1 ∨ k 3 = 0 ∨ k 3 = 1 := by omega
    rcases first with h0 | h0 | h0 <;> rcases next with h1 | h1 | h1 <;>
      rcases mid with h2 | h2 | h2 <;> rcases last with h3 | h3 | h3 <;> omega
  have hadj (j : Fin 4) : k ⟨j.val+1, by omega⟩ = -k ⟨j.val, by omega⟩ := by
    fin_cases j
    · change k 1 = -k 0; omega
    · change k 2 = -k 1; omega
    · change k 3 = -k 2; omega
    · change k 4 = -k 3; omega
  have hpattern : (∀ j, k j = 0) ∨ ∃ neg, ∀ j, k j = phase neg j.val := by
    have h0 := hband 0
    have a0 := hadj 0
    change k 1 = -k 0 at a0
    have a1 := hadj 1
    change k 2 = -k 1 at a1
    have a2 := hadj 2
    change k 3 = -k 2 at a2
    have a3 := hadj 3
    change k 4 = -k 3 at a3
    have hh : k 0 = 0 ∨ k 0 = 1 ∨ k 0 = -1 := by omega
    rcases hh with hh | hh | hh
    · left
      intro j
      match j with
      | ⟨0, _⟩ => change k 0 = 0; omega
      | ⟨1, _⟩ => change k 1 = 0; omega
      | ⟨2, _⟩ => change k 2 = 0; omega
      | ⟨3, _⟩ => change k 3 = 0; omega
      | ⟨4, _⟩ => change k 4 = 0; omega
    · right; refine ⟨false, ?_⟩
      intro j
      match j with
      | ⟨0, _⟩ =>
        change k 0 = phase false 0
        norm_num [phase]
        omega
      | ⟨1, _⟩ =>
        change k 1 = phase false 1
        norm_num [phase]
        omega
      | ⟨2, _⟩ =>
        change k 2 = phase false 2
        norm_num [phase]
        omega
      | ⟨3, _⟩ =>
        change k 3 = phase false 3
        norm_num [phase]
        omega
      | ⟨4, _⟩ =>
        change k 4 = phase false 4
        norm_num [phase]
        omega
    · right; refine ⟨true, ?_⟩
      intro j
      match j with
      | ⟨0, _⟩ =>
        change k 0 = phase true 0
        norm_num [phase]
        omega
      | ⟨1, _⟩ =>
        change k 1 = phase true 1
        norm_num [phase]
        omega
      | ⟨2, _⟩ =>
        change k 2 = phase true 2
        norm_num [phase]
        omega
      | ⟨3, _⟩ =>
        change k 3 = phase true 3
        norm_num [phase]
        omega
      | ⟨4, _⟩ =>
        change k 4 = phase true 4
        norm_num [phase]
        omega
  rcases hpattern with hzero | ⟨neg, hneg⟩
  · intro j
    rw [hk j, hzero j]
    norm_num
  · exfalso
    apply infeasible neg z b hpos hcap hb₂
    · intro j
      rw [hk j, hneg j]
    · intro j
      have ht := hneg j
      have hn : k j = 1 ∨ k j = -1 := by
        cases neg <;> fin_cases j <;> norm_num [phase] at ht ⊢ <;> omega
      have hl := hbI ⟨j.val, by omega⟩
      have hu := hbI ⟨j.val+4, by omega⟩
      have hl' := hb₂ ⟨j.val, by omega⟩
      have hu' := hb₂ ⟨j.val+4, by omega⟩
      have hh := hdiv j
      dsimp [f] at hh
      omega

theorem cubic_block_density :
    ((cap 0 : ℝ)+(cap 1 : ℝ)) / 144 = 25/144 := by norm_num [cap]

end Erdos142CubicWaveFour

#print axioms Erdos142CubicWaveFour.cubic_lift_nine
#print axioms Erdos142CubicWaveFour.cubic_block_density
