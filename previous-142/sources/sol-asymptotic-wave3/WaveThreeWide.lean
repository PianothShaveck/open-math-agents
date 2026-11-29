module

public import WaveThreeOuter
public import WaveThreeWideTable
public meta import Mathlib.Tactic.FinCases
public meta import Mathlib.Tactic.IntervalCases

@[expose] public section

namespace Erdos142WaveThree

open Finset

def intervalGrid (L a b c e : ℕ) (hL : 0 < L) : GridBlock where
  L := L
  positive := hL
  cells := (range L).filter fun n => (a ≤ n ∧ n < b) ∨ (c ≤ n ∧ n < e)
  bounded := filter_subset _ _

lemma interval_has (L a b c e : ℕ) (hL : 0 < L) {x : ℝ}
    (hx : 0 ≤ x) (hx' : x < 1) :
    (intervalGrid L a b c e hL).Has x ↔
      ((a : ℝ) ≤ (L : ℝ)*x ∧ (L : ℝ)*x < b) ∨
        ((c : ℝ) ≤ (L : ℝ)*x ∧ (L : ℝ)*x < e) := by
  have hn : 0 ≤ (L : ℝ)*x := by positivity
  have hp : (0 : ℝ) < L := by exact_mod_cast hL
  have hr : ⌊(L : ℝ)*x⌋₊ < L := (Nat.floor_lt hn).2 (by nlinarith)
  have low (n : ℕ) : n ≤ ⌊(L : ℝ)*x⌋₊ ↔ (n : ℝ) ≤ (L : ℝ)*x :=
    ⟨fun h => (Nat.cast_le.mpr h).trans (Nat.floor_le hn), Nat.le_floor⟩
  simp only [GridBlock.Has, intervalGrid, mem_filter, mem_range, hr, true_and,
    low, Nat.floor_lt hn]

def gridWide : GridBlock := intervalGrid 28 0 9 16 25 (by decide)

theorem gridWide_density : gridWide.density = 9/14 := by
  change ((gridWide.cells.card : ℝ) / 28) = _
  rw [show gridWide.cells.card = 18 by decide +kernel]
  norm_num

private def path (c s₀ s₁ s₂ s₃ s₄ s₅ j : ℕ) : ℤ :=
  (c : ℤ) + (if 0 < j then s₀ else 0) + (if 1 < j then s₁ else 0) +
    (if 2 < j then s₂ else 0) + (if 3 < j then s₃ else 0) +
    (if 4 < j then s₄ else 0) + (if 5 < j then s₅ else 0)

private def lower (c : ℤ) : ℤ := 14*c+2*(c%2)

private def wideCode (c : Fin 2) (s₀ s₁ : Fin 3) (u : Fin 81) : ℕ :=
  (wideCerts.getD (9*c.val+3*s₀.val+s₁.val) #[]).getD u.val 0

private def wideAccept (c : Fin 2) (s₀ s₁ : Fin 3) (u : Fin 81) : Bool :=
  let s₂ := u.val/27
  let s₃ := u.val/9%3
  let s₄ := u.val/3%3
  let s₅ := u.val%3
  let n := wideCode c s₀ s₁ u
  let i := n/343
  let j := n/49%7
  let a := n/7%7
  let b := n%7
  let w (j : ℕ) := lower (path c.val s₀.val s₁.val s₂ s₃ s₄ s₅ j)
  ((s₀.val == s₁.val) && (s₀.val == s₂) && (s₀.val == s₃) &&
    (s₀.val == s₄) && (s₀.val == s₅)) ||
  decide (i < j ∧ a < b ∧ j < 7 ∧ b < 7 ∧
    (w b-w a+9)*((j : ℤ)-i) ≤ (w j-w i-9)*((b : ℤ)-a))

set_option maxHeartbeats 1500000 in
private theorem wide_accept (c : Fin 2) (s₀ s₁ : Fin 3) :
    (List.finRange 81).all (wideAccept c s₀ s₁) = true := by
  fin_cases c <;> fin_cases s₀ <;> fin_cases s₁ <;> decide +kernel

private lemma wide_carries (C : ℕ → ℤ) (u v : ℝ)
    (hC : C 0 = 0 ∨ C 0 = 1)
    (hstep : ∀ j < 6, 0 ≤ C (j+1)-C j ∧ C (j+1)-C j < 3)
    (hband : ∀ j < 7, (lower (C j) : ℝ) ≤ u+(j : ℝ)*v ∧
      u+(j : ℝ)*v < (lower (C j) : ℝ)+9) :
    ∀ j, j+2 < 7 → C (j+2)-2*C (j+1)+C j=0 := by
  let c : Fin 2 := ⟨(C 0).toNat, by omega⟩
  let s (j : ℕ) (hj : j < 6) : Fin 3 := ⟨(C (j+1)-C j).toNat, by have := hstep j hj; omega⟩
  have hc : (c.val : ℤ) = C 0 := by dsimp [c]; omega
  have hs (j : ℕ) (hj : j < 6) : ((s j hj).val : ℤ) = C (j+1)-C j := by
    dsimp [s]
    have := hstep j hj
    omega
  let s₀ := s 0 (by decide)
  let s₁ := s 1 (by decide)
  let s₂ := s 2 (by decide)
  let s₃ := s 3 (by decide)
  let s₄ := s 4 (by decide)
  let s₅ := s 5 (by decide)
  have hf₀ := s₂.isLt
  have hf₁ := s₃.isLt
  have hf₂ := s₄.isLt
  have hf₃ := s₅.isLt
  let t : Fin 81 := ⟨27*s₂.val+9*s₃.val+3*s₄.val+s₅.val, by omega⟩
  have ht₂ : t.val/27 = s₂.val := by dsimp [t]; omega
  have ht₃ : t.val/9%3 = s₃.val := by dsimp [t]; omega
  have ht₄ : t.val/3%3 = s₄.val := by dsimp [t]; omega
  have ht₅ : t.val%3 = s₅.val := by dsimp [t]; omega
  have H₀ : (s₀.val : ℤ) = C 1-C 0 := hs 0 (by decide)
  have H₁ : (s₁.val : ℤ) = C 2-C 1 := hs 1 (by decide)
  have H₂ : (s₂.val : ℤ) = C 3-C 2 := hs 2 (by decide)
  have H₃ : (s₃.val : ℤ) = C 4-C 3 := hs 3 (by decide)
  have H₄ : (s₄.val : ℤ) = C 5-C 4 := hs 4 (by decide)
  have H₅ : (s₅.val : ℤ) = C 6-C 5 := hs 5 (by decide)
  have hpath (j : ℕ) (hj : j < 7) :
      path c.val s₀.val s₁.val s₂.val s₃.val s₄.val s₅.val j = C j := by
    interval_cases j <;> norm_num [path] <;> omega
  have h := List.all_eq_true.mp (wide_accept c s₀ s₁) t (List.mem_finRange t)
  simp only [wideAccept, ht₂, ht₃, ht₄, ht₅, Bool.or_eq_true, Bool.and_eq_true,
    beq_iff_eq, decide_eq_true_eq] at h
  rcases h with ⟨⟨⟨⟨h₁,h₂⟩,h₃⟩,h₄⟩,h₅⟩ | h
  · intro j hj
    have hj' : j < 5 := by omega
    interval_cases j <;> norm_num <;> omega
  · let n := wideCode c s₀ s₁ t
    let i := n/343
    let j := n/49%7
    let a := n/7%7
    let b := n%7
    let w (j : ℕ) := lower (path c.val s₀.val s₁.val s₂.val s₃.val s₄.val s₅.val j)
    change i < j ∧ a < b ∧ j < 7 ∧ b < 7 ∧
      (w b-w a+9)*((j : ℤ)-i) ≤ (w j-w i-9)*((b : ℤ)-a) at h
    obtain ⟨hij,hab,hj,hb,hbad⟩ := h
    have hbi := hband i (hij.trans hj)
    have hbj := hband j hj
    have hba := hband a (hab.trans hb)
    have hbb := hband b hb
    have hcastij : (i : ℝ) < j := by exact_mod_cast hij
    have hcastab : (a : ℝ) < b := by exact_mod_cast hab
    have hwi (j : ℕ) (hj : j < 7) : w j = lower (C j) := by
      dsimp [w]
      rw [hpath j hj]
    have hl : (w j : ℝ)-w i-9 < ((j : ℝ)-i)*v := by
      rw [hwi j hj,hwi i (hij.trans hj)]
      linarith [hbi.2,hbj.1]
    have hu : ((b : ℝ)-a)*v < (w b : ℝ)-w a+9 := by
      rw [hwi b hb,hwi a (hab.trans hb)]
      linarith [hba.1,hbb.2]
    have hleft := mul_lt_mul_of_pos_right hl (sub_pos.mpr hcastab)
    have hright := mul_lt_mul_of_pos_right hu (sub_pos.mpr hcastij)
    have heq : ((j : ℝ)-i)*v*((b : ℝ)-a) = ((b : ℝ)-a)*v*((j : ℝ)-i) := by ring
    rw [heq] at hleft
    have hbad' : ((w b : ℝ)-w a+9)*((j : ℝ)-i) ≤
        ((w j : ℝ)-w i-9)*((b : ℝ)-a) := by exact_mod_cast hbad
    exact False.elim (not_le_of_gt (hleft.trans hright) hbad')

theorem wide_seven_lift (x : ℕ → ℝ) (step : ℝ)
    (hx : ∀ j < 7, 0 ≤ x j ∧ x j < 1 ∧ gridWide.Has (x j))
    (hs : ∀ j, j+1 < 7 → ModOne (x (j+1)-x j) step) :
    ∀ j, j+2 < 7 → second (fun n => Int.fract (2*x n)) j=0 := by
  let δ := Int.fract step
  let v (j : ℕ) := x 0+(j : ℝ)*δ
  let C (j : ℕ) := ⌊2*v j⌋
  have hδ₀ : 0 ≤ δ := Int.fract_nonneg _
  have hδ₁ : δ < 1 := Int.fract_lt_one _
  have hd : ModOne step δ := ⟨⌊step⌋, (Int.fract_add_floor step).symm⟩
  have hmod (j : ℕ) (hj : j < 7) : ModOne (x j) (v j) := by
    induction j with
    | zero => exact ⟨0, by simp [v]⟩
    | succ j ih =>
      have h := ((hs j hj).trans hd).add (ih (by omega))
      refine h.congr (by ring) ?_
      simp only [v, Nat.cast_succ]
      ring
  have hC : C 0 = 0 ∨ C 0 = 1 := by
    have h := hx 0 (by decide)
    have hl : (0 : ℝ) ≤ 2*x 0 := by linarith [h.1]
    have hL : 0 ≤ ⌊2*x 0⌋ := Int.floor_nonneg.mpr hl
    have hU : ⌊2*x 0⌋ < 2 := by
      rw [Int.floor_lt]
      norm_num
      exact h.2.1
    have hzero : C 0 = ⌊2*x 0⌋ := by simp [C,v]
    omega
  have hstep (j : ℕ) (_ : j < 6) : 0 ≤ C (j+1)-C j ∧ C (j+1)-C j < 3 := by
    have hv : 2*v (j+1) = 2*v j+2*δ := by simp only [v, Nat.cast_add, Nat.cast_one]; ring
    have h₀ : (C j : ℝ) ≤ 2*v j := Int.floor_le _
    have h₁ : 2*v j < (C j : ℝ)+1 := Int.lt_floor_add_one _
    have h₂ : (C (j+1) : ℝ) ≤ 2*v (j+1) := Int.floor_le _
    have h₃ : 2*v (j+1) < (C (j+1) : ℝ)+1 := Int.lt_floor_add_one _
    have hL : (C j : ℝ) < (C (j+1) : ℝ)+1 := by linarith
    have hU : (C (j+1) : ℝ) < (C j : ℝ)+3 := by linarith
    have hL' : C j < C (j+1)+1 := by exact_mod_cast hL
    have hU' : C (j+1) < C j+3 := by exact_mod_cast hU
    omega
  have hloc (j : ℕ) (hj : j < 7) :
      Int.fract (2*x j) = 2*v j-C j ∧
        (lower (C j) : ℝ) ≤ 28*v j ∧ 28*v j < (lower (C j) : ℝ)+9 := by
    obtain ⟨hx₀,hx₁,hxb⟩ := hx j hj
    have hseg := (interval_has 28 0 9 16 25 (by decide) hx₀ hx₁).1 hxb
    obtain ⟨n,hn⟩ := hmod j hj
    have H (b : ℤ) (hb : b=0 ∨ b=1)
        (hl : 16*(b : ℝ) ≤ 28*x j) (hu : 28*x j < 16*(b : ℝ)+9) :
        Int.fract (2*x j) = 2*v j-C j ∧
          (lower (C j) : ℝ) ≤ 28*v j ∧ 28*v j < (lower (C j) : ℝ)+9 := by
      have hB : ⌊2*x j⌋ = b := Int.floor_eq_iff.mpr (by
        rcases hb with rfl | rfl <;> norm_num at hl hu ⊢ <;> constructor <;> linarith)
      have hEq : C j = b-2*n := Int.floor_eq_iff.mpr (by
        obtain ⟨hlo,hhi⟩ := Int.floor_eq_iff.mp hB
        constructor <;> push_cast <;> linarith)
      have hb' : C j % 2 = b := by omega
      have hlo : (lower (C j) : ℝ) = 16*(b : ℝ)-28*(n : ℝ) := by
        rw [lower,hb',hEq]
        push_cast
        ring
      refine ⟨?_, by rw [hlo]; linarith, by rw [hlo]; linarith⟩
      rw [Int.fract, hB,hEq]
      push_cast
      linarith
    norm_num only [Nat.cast_ofNat, Nat.cast_zero] at hseg
    rcases hseg with h | h
    · exact H 0 (Or.inl rfl) (by push_cast; linarith [h.1]) (by push_cast; linarith [h.2])
    · exact H 1 (Or.inr rfl) (by push_cast; linarith [h.1]) (by push_cast; linarith [h.2])
  have hband (j : ℕ) (hj : j < 7) : (lower (C j) : ℝ) ≤ 28*x 0+(j : ℝ)*(28*δ) ∧
      28*x 0+(j : ℝ)*(28*δ) < (lower (C j) : ℝ)+9 := by
    rw [show 28*x 0+(j : ℝ)*(28*δ) = 28*v j by dsimp [v]; ring]
    exact (hloc j hj).2
  intro j hj
  have hc := wide_carries C (28*x 0) (28*δ) hC hstep hband j hj
  have hc' : (C (j+2) : ℝ)-2*(C (j+1) : ℝ)+C j = 0 := by exact_mod_cast hc
  simp only [second, (hloc j (by omega)).1, (hloc (j+1) (by omega)).1, (hloc (j+2) hj).1]
  simp only [v, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat]
  linarith

def affineWide (k : ℕ) (hk : 7 ≤ k) : AffineStage k where
  B := gridWide
  length := by omega
  potential x hx hs j hj := by
    let z (n : ℕ) := Int.fract (2*x n)
    have lift (n : ℕ) (hn : n+2 < k) : second z n=0 := by
      let w := min n (k-7)
      have h₀ : w ≤ n := Nat.min_le_left _ _
      have h₁ : w ≤ k-7 := Nat.min_le_right _ _
      have h₂ : n-w+2 < 7 := by dsimp [w]; omega
      have hp := wide_seven_lift (fun r => x (w+r)) (x 1-x 0)
        (fun r hr => hx (w+r) (by omega))
        (fun r hr => by simpa only [Nat.add_assoc] using hs (w+r) (by omega))
        (n-w) h₂
      simpa only [second,z, ← Nat.add_assoc, Nat.add_sub_of_le h₀] using hp
    have L (l : ℕ) (hl : l < 3) : second z (j+l)=0 := lift _ (by omega)
    have L₀ := L 0 (by decide)
    have L₁ := L 1 (by decide)
    have L₂ := L 2 (by decide)
    simp only [second, Nat.add_zero, show j+1+1=j+2 by omega,
      show j+1+2=j+3 by omega, show j+2+2=j+4 by omega] at L₀ L₁ L₂
    have hmid : z (j+4)-2*z (j+2)+z j=0 := by linarith
    right
    refine ⟨?_, L⟩
    change 0 ≤ (z j)^2+(z (j+4))^2-2*(z (j+2))^2
    have hsq := affine_sq hmid
    nlinarith [sq_nonneg (z (j+2)-z j)]

end Erdos142WaveThree
