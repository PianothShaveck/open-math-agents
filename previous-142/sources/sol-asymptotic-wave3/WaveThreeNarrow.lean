module

public import WaveThreeWide
public import AsymptoticBounds
public meta import Mathlib.Tactic.IntervalCases

@[expose] public section

namespace Erdos142WaveThree

open Erdos142Asymptotic

def gridNarrow : GridBlock := intervalGrid 30 7 15 19 29 (by decide)

theorem gridNarrow_density : gridNarrow.density = 3/5 := by
  change ((gridNarrow.cells.card : ℝ) / 30) = _
  rw [show gridNarrow.cells.card = 18 by decide +kernel]
  norm_num

def affineNarrow (k : ℕ) (hk : 5 ≤ k) : AffineStage k where
  B := gridNarrow
  length := hk
  potential x hx hs j hj := by
    have h (n : ℕ) (hn : n < k) : AffineBlock (30*x n) := by
      obtain ⟨h₀,h₁,h₂⟩ := hx n hn
      exact (interval_has 30 7 15 19 29 (by decide) h₀ h₁).mp h₂
    have s (n : ℕ) (hn : n+1 < k) :
        ModStep (30*(x 1-x 0)) (30*x n) (30*x (n+1)) := by
      obtain ⟨v,hv⟩ := hs n hn
      exact ⟨v, by linarith⟩
    have hres (n : ℕ) (hn : n < k) :
        affineResidue (30*x n) = 15*Int.fract (2*x n) := by
      rw [affineResidue_eq_fract (h n hn), show (30*x n)/15 = 2*x n by ring]
    let z (n : ℕ) := Int.fract (2*x n)
    have hgap : fiveGap (30*x j) (30*x (j+2)) (30*x (j+4)) =
        225*((z j)^2+(z (j+4))^2-2*(z (j+2))^2) := by
      rw [fiveGap, hres j (by omega), hres (j+2) (by omega), hres (j+4) hj]
      dsimp [z]
      ring
    have h₁ := s (j+1) (by omega)
    have h₂ := s (j+2) (by omega)
    have h₃ := s (j+3) (by omega)
    rw [show j+1+1=j+2 by omega] at h₁
    rw [show j+2+1=j+3 by omega] at h₂
    rw [show j+3+1=j+4 by omega] at h₃
    rcases affine_five_potential (h j (by omega)) (h (j+1) (by omega))
      (h (j+2) (by omega)) (h (j+3) (by omega)) (h (j+4) hj)
      (s j (by omega)) h₁ h₂ h₃ with H | ⟨v, H, he⟩
    · left
      rw [hgap] at H
      linarith
    · right
      rw [hgap] at he
      obtain ⟨e₁,e₂,e₃,e₄⟩ := H
      rw [hres j (by omega), hres (j+1) (by omega)] at e₁
      rw [hres (j+1) (by omega), hres (j+2) (by omega)] at e₂
      rw [hres (j+2) (by omega), hres (j+3) (by omega)] at e₃
      rw [hres (j+3) (by omega), hres (j+4) hj] at e₄
      change 15*z (j+1)-15*z j=v at e₁
      change 15*z (j+2)-15*z (j+1)=v at e₂
      change 15*z (j+3)-15*z (j+2)=v at e₃
      change 15*z (j+4)-15*z (j+3)=v at e₄
      constructor
      · nlinarith [sq_nonneg v]
      · intro l hl
        interval_cases l <;>
          simp only [second, Nat.add_zero, show j+1+1=j+2 by omega,
            show j+1+2=j+3 by omega, show j+2+2=j+4 by omega] <;>
          linarith

end Erdos142WaveThree
