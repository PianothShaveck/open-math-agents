module

public import Behrend142
public import Window142
public import ErdosProblems.Erdos140
public import OMAReductions.R_Erdos142_erdos_142_variants_lower_R1

@[expose] public section

/-!
# The two three-term steps of Erdős Problem 142

The quantitative input is the Kelley–Meka theorem proved by the formalization
of Erdős Problem 140 at plby/lean-proofs (8822f7ddef30fadbd92e1c6ab4ed897af356af5e).
The interval comparison is in Behrend142.lean. Absorbing the big-O constant
into a factor of log N gives the exact statement of R1.H1. The reciprocal
window equivalence then gives R3.H1.
-/

namespace Erdos142

open Asymptotics Filter Real

/-- For three-term progressions, one extra power of the log absorbs the constant. -/
theorem r_three_le_div_log_sq :
    ∀ᶠ N : ℕ in atTop, (r 3 N : ℝ) ≤ (N : ℝ) / log N ^ (2 : ℝ) := by
  obtain ⟨C, hC⟩ := (Erdos140.erdos_140 3 (by norm_num)).bound
  have hlog : Tendsto (fun N : ℕ ↦ log (N : ℝ)) atTop atTop :=
    tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  filter_upwards [hC, hlog.eventually_ge_atTop (max 1 C)] with N hN hL
  have hLpos : 0 < log (N : ℝ) := zero_lt_one.trans_le ((le_max_left _ _).trans hL)
  have hnonneg : 0 ≤ (N : ℝ) / log N ^ (3 : ℝ) := by positivity
  have hN' : (Erdos140.r3 N : ℝ) ≤ C * ((N : ℝ) / log N ^ (3 : ℝ)) := by
    simpa only [Real.norm_of_nonneg (Nat.cast_nonneg _), Real.norm_of_nonneg hnonneg] using hN
  have hr : r 3 N = Erdos140.r3 N := r_three_eq_addRothNumber N
  rw [hr]
  calc
    _ ≤ C * ((N : ℝ) / log N ^ (3 : ℝ)) := hN'
    _ ≤ log N * ((N : ℝ) / log N ^ (3 : ℝ)) :=
      mul_le_mul_of_nonneg_right ((le_max_right _ _).trans hL) hnonneg
    _ = _ := by
      simp only [Real.rpow_ofNat]
      field_simp [hLpos.ne']

theorem lower_r1_h1 : OMA.R_Erdos142_erdos_142_variants_lower_R1.H1 := by
  refine ⟨1, zero_lt_one, ?_⟩
  simpa only [one_add_one_eq_two] using r_three_le_div_log_sq

theorem r_three_littleO :
    (fun N ↦ (r 3 N : ℝ)) =o[atTop] (fun N : ℕ ↦ (N : ℝ) / log N) := by
  obtain ⟨ε, hε, hbound⟩ := lower_r1_h1
  exact OMA.R_Erdos142_erdos_142_variants_lower_R1.of_power_saving 3 ε hε hbound

theorem lower_r3_h1 : OMA.R_Erdos142_erdos_142_variants_lower_R3.H1 :=
  (reciprocal_window_iff_littleO (k := 3) (by decide)).mpr r_three_littleO

end Erdos142

#print axioms Erdos140.erdos_140
#print axioms Erdos142.r_three_le_div_log_sq
#print axioms Erdos142.lower_r1_h1
#print axioms Erdos142.r_three_littleO
#print axioms Erdos142.lower_r3_h1
