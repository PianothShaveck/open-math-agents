module

public import WaveFourDifferences
public import CubicLift25_144

@[expose] public section

namespace Erdos142WaveFour

open Erdos142WaveThree Erdos142CubicWaveFour

/-- The density-25/144 block has a modular quartic with a nonzero fifth residue difference. -/
theorem cubic_block_modular_quartic_counterexample :
    ∃ x : ℕ → ℝ, (∀ j < 9, CubicBlock25_144 (x j)) ∧
      (∀ j, j+5 < 9 → ModOne (diff 5 x j) 0) ∧
      diff 5 (fun j => res (x j)) 0 ≠ 0 := by
  let x (j : ℕ) : ℝ := if j % 2 = 0 then 0 else 1/16
  have hfloor : ⌊(2 : ℝ) * (1/16)⌋ = 0 := Int.floor_eq_iff.mpr (by norm_num)
  have hfrac : Int.fract ((2 : ℝ) * (1/16)) = 1/8 := by
    rw [Int.fract, hfloor]
    norm_num
  refine ⟨x, ?_, ?_, ?_⟩
  · intro j _
    by_cases h : j % 2 = 0 <;>
      norm_num [x, h, CubicBlock25_144, cap, res, hfloor, hfrac]
  · intro j hj
    have hj' : j < 4 := by omega
    interval_cases j
    · exact ⟨1, by norm_num [diff, x]⟩
    · exact ⟨-1, by norm_num [diff, x]⟩
    · exact ⟨1, by norm_num [diff, x]⟩
    · exact ⟨-1, by norm_num [diff, x]⟩
  · norm_num [diff, x, res, hfrac]

end Erdos142WaveFour
