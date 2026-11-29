module

public import WaveThreeWide
public import AffineNineTable

@[expose] public section

namespace Erdos142WaveFour

open Erdos142WaveThree Finset

def gridNine : GridBlock := intervalGrid 12 0 4 7 11 (by decide)

theorem gridNine_density : gridNine.density = 2/3 := by
  change ((gridNine.cells.card : ℝ) / 12) = _
  rw [show gridNine.cells.card = 8 by decide +kernel]
  norm_num

private def path (c s0 s1 s2 s3 s4 s5 s6 s7 j : ℕ) : ℤ :=
  (c : ℤ) + (if 0 < j then s0 else 0) + (if 1 < j then s1 else 0) + (if 2 < j then s2 else 0) + (if 3 < j then s3 else 0)
   + (if 4 < j then s4 else 0) + (if 5 < j then s5 else 0) + (if 6 < j then s6 else 0) + (if 7 < j then s7 else 0)

private def lower (c : ℤ) : ℤ := 6*c+c%2

private def code (c : Fin 2) (s₀ s₁ s₂ s₃ : Fin 3) (u : Fin 81) : ℕ :=
  ((affineNineCerts.getD (9*c.val+3*s₀.val+s₁.val) #[]).getD (3*s₂.val+s₃.val) #[]).getD u.val 0

private def accept (c : Fin 2) (s₀ s₁ s₂ s₃ : Fin 3) (u : Fin 81) : Bool :=
  let s₄ := u.val/27
  let s₅ := u.val/9%3
  let s₆ := u.val/3%3
  let s₇ := u.val%3
  let n := code c s₀ s₁ s₂ s₃ u
  let i := n/729
  let j := n/81%9
  let a := n/9%9
  let b := n%9
  let w (j : ℕ) := lower (path c.val s₀.val s₁.val s₂.val s₃.val s₄ s₅ s₆ s₇ j)
  ((s₀.val == s₁.val) && (s₀.val == s₂.val) && (s₀.val == s₃.val) &&
    (s₀.val == s₄) && (s₀.val == s₅) && (s₀.val == s₆) && (s₀.val == s₇)) ||
  decide (i < j ∧ a < b ∧ j < 9 ∧ b < 9 ∧
    (w b-w a+4)*((j : ℤ)-i) ≤ (w j-w i-4)*((b : ℤ)-a))

set_option maxHeartbeats 12000000 in
private theorem accepted (c : Fin 2) (s₀ s₁ s₂ s₃ : Fin 3) :
    (List.finRange 81).all (accept c s₀ s₁ s₂ s₃) = true := by
  fin_cases c <;> fin_cases s₀ <;> fin_cases s₁ <;> fin_cases s₂ <;> fin_cases s₃ <;> decide +kernel

private lemma carries (C : ℕ → ℤ) (u v : ℝ)
    (hC : C 0 = 0 ∨ C 0 = 1)
    (hstep : ∀ j < 8, 0 ≤ C (j+1)-C j ∧ C (j+1)-C j < 3)
    (hband : ∀ j < 9, (lower (C j) : ℝ) ≤ u+(j : ℝ)*v ∧
      u+(j : ℝ)*v < (lower (C j) : ℝ)+4) :
    ∀ j, j+2 < 9 → C (j+2)-2*C (j+1)+C j=0 := by
  let c : Fin 2 := ⟨(C 0).toNat, by omega⟩
  let s (j : ℕ) (hj : j < 8) : Fin 3 := ⟨(C (j+1)-C j).toNat, by have := hstep j hj; omega⟩
  have hc : (c.val : ℤ) = C 0 := by dsimp [c]; omega
  have hs (j : ℕ) (hj : j < 8) : ((s j hj).val : ℤ) = C (j+1)-C j := by
    dsimp [s]
    have := hstep j hj
    omega
  let s₀ := s 0 (by decide)
  let s₁ := s 1 (by decide)
  let s₂ := s 2 (by decide)
  let s₃ := s 3 (by decide)
  let s₄ := s 4 (by decide)
  let s₅ := s 5 (by decide)
  let s₆ := s 6 (by decide)
  let s₇ := s 7 (by decide)
  have hf₄ := s₄.isLt
  have hf₅ := s₅.isLt
  have hf₆ := s₆.isLt
  have hf₇ := s₇.isLt
  let t : Fin 81 := ⟨27*s₄.val+9*s₅.val+3*s₆.val+s₇.val, by omega⟩
  have ht₄ : t.val/27 = s₄.val := by dsimp [t]; omega
  have ht₅ : t.val/9%3 = s₅.val := by dsimp [t]; omega
  have ht₆ : t.val/3%3 = s₆.val := by dsimp [t]; omega
  have ht₇ : t.val%3 = s₇.val := by dsimp [t]; omega
  have H₀ : (s₀.val : ℤ) = C 1-C 0 := hs 0 (by decide)
  have H₁ : (s₁.val : ℤ) = C 2-C 1 := hs 1 (by decide)
  have H₂ : (s₂.val : ℤ) = C 3-C 2 := hs 2 (by decide)
  have H₃ : (s₃.val : ℤ) = C 4-C 3 := hs 3 (by decide)
  have H₄ : (s₄.val : ℤ) = C 5-C 4 := hs 4 (by decide)
  have H₅ : (s₅.val : ℤ) = C 6-C 5 := hs 5 (by decide)
  have H₆ : (s₆.val : ℤ) = C 7-C 6 := hs 6 (by decide)
  have H₇ : (s₇.val : ℤ) = C 8-C 7 := hs 7 (by decide)
  have hpath (j : ℕ) (hj : j < 9) :
      path c.val s₀.val s₁.val s₂.val s₃.val s₄.val s₅.val s₆.val s₇.val j = C j := by
    interval_cases j <;> norm_num [path] <;> omega
  have h := List.all_eq_true.mp (accepted c s₀ s₁ s₂ s₃) t (List.mem_finRange t)
  simp only [accept, ht₄, ht₅, ht₆, ht₇, Bool.or_eq_true, Bool.and_eq_true,
    beq_iff_eq, decide_eq_true_eq] at h
  rcases h with ⟨⟨⟨⟨⟨⟨h₁,h₂⟩,h₃⟩,h₄⟩,h₅⟩,h₆⟩,h₇⟩ | h
  · intro j hj
    have hj' : j < 7 := by omega
    interval_cases j <;> norm_num <;> omega
  · let n := code c s₀ s₁ s₂ s₃ t
    let i := n/729
    let j := n/81%9
    let a := n/9%9
    let b := n%9
    let w (j : ℕ) := lower (path c.val s₀.val s₁.val s₂.val s₃.val s₄.val s₅.val s₆.val s₇.val j)
    change i < j ∧ a < b ∧ j < 9 ∧ b < 9 ∧
      (w b-w a+4)*((j : ℤ)-i) ≤ (w j-w i-4)*((b : ℤ)-a) at h
    obtain ⟨hij,hab,hj,hb,hbad⟩ := h
    have hbi := hband i (hij.trans hj)
    have hbj := hband j hj
    have hba := hband a (hab.trans hb)
    have hbb := hband b hb
    have hcastij : (i : ℝ) < j := by exact_mod_cast hij
    have hcastab : (a : ℝ) < b := by exact_mod_cast hab
    have hwi (j : ℕ) (hj : j < 9) : w j = lower (C j) := by
      dsimp [w]
      rw [hpath j hj]
    have hl : (w j : ℝ)-w i-4 < ((j : ℝ)-i)*v := by
      rw [hwi j hj,hwi i (hij.trans hj)]
      linarith [hbi.2,hbj.1]
    have hu : ((b : ℝ)-a)*v < (w b : ℝ)-w a+4 := by
      rw [hwi b hb,hwi a (hab.trans hb)]
      linarith [hba.1,hbb.2]
    have hleft := mul_lt_mul_of_pos_right hl (sub_pos.mpr hcastab)
    have hright := mul_lt_mul_of_pos_right hu (sub_pos.mpr hcastij)
    have heq : ((j : ℝ)-i)*v*((b : ℝ)-a) = ((b : ℝ)-a)*v*((j : ℝ)-i) := by ring
    rw [heq] at hleft
    have hbad' : ((w b : ℝ)-w a+4)*((j : ℝ)-i) ≤
        ((w j : ℝ)-w i-4)*((b : ℝ)-a) := by exact_mod_cast hbad
    exact False.elim (not_le_of_gt (hleft.trans hright) hbad')

theorem affine_nine_lift (x : ℕ → ℝ) (step : ℝ)
    (hx : ∀ j < 9, 0 ≤ x j ∧ x j < 1 ∧ gridNine.Has (x j))
    (hs : ∀ j, j+1 < 9 → ModOne (x (j+1)-x j) step) :
    ∀ j, j+2 < 9 → second (fun n => Int.fract (2*x n)) j=0 := by
  let δ := Int.fract step
  let v (j : ℕ) := x 0+(j : ℝ)*δ
  let C (j : ℕ) := ⌊2*v j⌋
  have hδ₀ : 0 ≤ δ := Int.fract_nonneg _
  have hδ₁ : δ < 1 := Int.fract_lt_one _
  have hd : ModOne step δ := ⟨⌊step⌋, (Int.fract_add_floor step).symm⟩
  have hmod (j : ℕ) (hj : j < 9) : ModOne (x j) (v j) := by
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
  have hstep (j : ℕ) (_ : j < 8) : 0 ≤ C (j+1)-C j ∧ C (j+1)-C j < 3 := by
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
  have hloc (j : ℕ) (hj : j < 9) :
      Int.fract (2*x j) = 2*v j-C j ∧
        (lower (C j) : ℝ) ≤ 12*v j ∧ 12*v j < (lower (C j) : ℝ)+4 := by
    obtain ⟨hx₀,hx₁,hxb⟩ := hx j hj
    have hseg := (interval_has 12 0 4 7 11 (by decide) hx₀ hx₁).1 hxb
    obtain ⟨n,hn⟩ := hmod j hj
    have H (b : ℤ) (hb : b=0 ∨ b=1)
        (hl : 7*(b : ℝ) ≤ 12*x j) (hu : 12*x j < 7*(b : ℝ)+4) :
        Int.fract (2*x j) = 2*v j-C j ∧
          (lower (C j) : ℝ) ≤ 12*v j ∧ 12*v j < (lower (C j) : ℝ)+4 := by
      have hB : ⌊2*x j⌋ = b := Int.floor_eq_iff.mpr (by
        rcases hb with rfl | rfl <;> norm_num at hl hu ⊢ <;> constructor <;> linarith)
      have hEq : C j = b-2*n := Int.floor_eq_iff.mpr (by
        obtain ⟨hlo,hhi⟩ := Int.floor_eq_iff.mp hB
        constructor <;> push_cast <;> linarith)
      have hb' : C j % 2 = b := by omega
      have hlo : (lower (C j) : ℝ) = 7*(b : ℝ)-12*(n : ℝ) := by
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
  have hband (j : ℕ) (hj : j < 9) : (lower (C j) : ℝ) ≤ 12*x 0+(j : ℝ)*(12*δ) ∧
      12*x 0+(j : ℝ)*(12*δ) < (lower (C j) : ℝ)+4 := by
    rw [show 12*x 0+(j : ℝ)*(12*δ) = 12*v j by dsimp [v]; ring]
    exact (hloc j hj).2
  intro j hj
  have hc := carries C (12*x 0) (12*δ) hC hstep hband j hj
  have hc' : (C (j+2) : ℝ)-2*(C (j+1) : ℝ)+C j = 0 := by exact_mod_cast hc
  simp only [second, (hloc j (by omega)).1, (hloc (j+1) (by omega)).1, (hloc (j+2) hj).1]
  simp only [v, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat]
  linarith

def affineNine (k : ℕ) (hk : 9 ≤ k) : AffineStage k where
  B := gridNine
  length := by omega
  potential x hx hs j hj := by
    let z (n : ℕ) := Int.fract (2*x n)
    have lift (n : ℕ) (hn : n+2 < k) : second z n=0 := by
      let w := min n (k-9)
      have h₀ : w ≤ n := Nat.min_le_left _ _
      have h₁ : w ≤ k-9 := Nat.min_le_right _ _
      have h₂ : n-w+2 < 9 := by dsimp [w]; omega
      have hp := affine_nine_lift (fun r => x (w+r)) (x 1-x 0)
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

end Erdos142WaveFour
