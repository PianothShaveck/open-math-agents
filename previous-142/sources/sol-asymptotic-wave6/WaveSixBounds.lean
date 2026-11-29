module

public import WaveSixSignedBlock
public import RothBridge
public import WaveFourDifferences

/-! The three-term transfer follows the pinned CubeJerry / 555tery integer
argument. Its cutoff is made explicit by retaining the witness for exponential
domination. The two higher-order coefficient calculations below are arithmetic. -/
@[expose] public section
namespace Erdos142WaveSix
open Erdos142BlockCertificate Real Finset QuandleResearch.Erdos142
noncomputable section

def threeCoefficient : ℝ := 2.18219

theorem threeCoefficient_lt : threeCoefficient < 2.1822 := by norm_num [threeCoefficient]

private lemma log_upper {x y : ℝ} (hx : 0 ≤ x) (hy : 0 < y) (n : ℕ)
    (h : y < ∑ i ∈ range n, x^i/(i.factorial:ℝ)) : log y < x :=
  (log_lt_iff_lt_exp hy).2 (h.trans_le (sum_le_exp_of_nonneg hx n))

theorem grid_coefficient_lt : 2*sqrt (log ((3801/12500:ℝ)⁻¹)) < threeCoefficient := by
  have h : log (12500/3801:ℝ) < (2.18219/2)^2 :=
    log_upper (by norm_num) (by norm_num) 12 (by norm_num [sum_range_succ,Nat.factorial])
  have hs := Real.sq_sqrt (Real.log_nonneg (show 1≤(12500/3801:ℝ) by norm_num))
  norm_num only [show (3801/12500:ℝ)⁻¹=12500/3801 by norm_num]
  unfold threeCoefficient
  nlinarith

def cutoff (ρ : ℝ) (H : ℕ) (C : ℝ) : ℕ :=
  let a := log ρ⁻¹
  let b := sqrt a
  let d := C-2*b
  let M := 1536*((H:ℝ)*(1/b+1)+1)*exp a
  ⌊exp ((max 1 (4*M/d^2))^2)⌋₊+1


private lemma dominates (d M : ℝ) (hd : 0 < d) : ∀ u : ℝ, max 1 (4*M/d^2) ≤ u → M*u ≤ exp (d*u) := by
  intro u hu
  have hu1 : 1 ≤ u := le_trans (le_max_left _ _) hu
  have hu0 : 0 ≤ u := by linarith
  have hU : 4 * M / d^2 ≤ u := le_trans (le_max_right _ _) hu
  have hcoef : 4 * M ≤ u * d^2 :=
    (div_le_iff₀ (by positivity : 0 < d^2)).mp hU
  have hquad : M * u ≤ (d * u / 2)^2 := by
    nlinarith [mul_le_mul_of_nonneg_left hcoef hu0]
  have hv : 0 ≤ d * u / 2 := by positivity
  have he : d * u / 2 ≤ Real.exp (d * u / 2) := by
    linarith [Real.add_one_le_exp (d * u / 2)]
  have hs := mul_le_mul he he hv (Real.exp_pos _).le
  calc
    _ ≤ (d * u / 2)^2 := hquad
    _ ≤ Real.exp (d * u / 2) * Real.exp (d * u / 2) := by
      simpa only [pow_two] using hs
    _ = _ := by
      rw [← Real.exp_add]
      congr 1
      ring

private theorem roth_explicit (ρ : ℝ) (H p0 : ℕ)
    (family : UniformDensity ρ H p0) (hρ : 0 < ρ) (hρ1 : ρ < 1) (C : ℝ)
    (hC : 2 * Real.sqrt (Real.log (ρ⁻¹)) < C) :
    ∀ N : ℕ, cutoff ρ H C ≤ N →
      (N : ℝ) * Real.exp (-C * Real.sqrt (Real.log (N : ℝ))) ≤
        (rothNumberNat N : ℝ) := by
  let a : ℝ := Real.log (ρ⁻¹)
  let b : ℝ := Real.sqrt a
  let d : ℝ := C - 2 * b
  let M : ℝ := 1536 * (H * (1 / b + 1) + 1) * Real.exp a
  have ha : 0 < a := Real.log_pos ((one_lt_inv₀ hρ).mpr hρ1)
  have hb : 0 < b := Real.sqrt_pos.2 ha
  have hd : 0 < d := by dsimp [d, b, a]; linarith
  let U := max 1 (4*M/d^2)
  have hU : 1 ≤ U := le_max_left _ _
  have hdom := dominates d M hd
  let N₀ : ℕ := ⌊Real.exp (U^2)⌋₊ + 1
  intro N hN
  change N₀ ≤ N at hN
  have hN₀ : 0 < N₀ := by dsimp [N₀]; omega
  have hN1 : 1 ≤ N := by omega
  have hNp : 0 < (N : ℝ) := by exact_mod_cast (show 0 < N by omega)
  have hNN : (N₀ : ℝ) ≤ (N : ℝ) := by exact_mod_cast hN
  have hexp : Real.exp (U^2) < (N₀ : ℝ) := by
    dsimp [N₀]
    push_cast
    exact Nat.lt_floor_add_one _
  have hlog : U^2 ≤ Real.log (N : ℝ) :=
    (Real.le_log_iff_exp_le hNp).2 (le_trans hexp.le hNN)
  let u : ℝ := Real.sqrt (Real.log (N : ℝ))
  have hu0 : 0 ≤ u := Real.sqrt_nonneg _
  have hu2 : u^2 = Real.log (N : ℝ) :=
    Real.sq_sqrt (Real.log_nonneg (by exact_mod_cast hN1))
  have huU : U ≤ u := by
    by_contra hn
    have hpos : 0 < U - u := by linarith
    have hpos' : 0 < U + u := by linarith
    nlinarith [mul_pos hpos hpos']
  have hu1 : 1 ≤ u := le_trans hU huU
  have hD := hdom u huU
  have hr : 1 ≤ (rothNumberNat N : ℝ) := by exact_mod_cast roth_at_least_one N hN1
  have hr0 : 0 ≤ (rothNumberNat N : ℝ) := by positivity
  have hbase := roth_sqrt_bound ρ H p0 family hρ hρ1 N hN1
  change (N : ℝ) * Real.exp (-(2 * b * u + a)) <
    512 * (H * (u / b + 1) + 1) * ((rothNumberNat N : ℝ) + 2) at hbase
  have hpoly : 512 * (H * (u / b + 1) + 1) ≤
      512 * (H * (1 / b + 1) + 1) * u := by
    have hquot : u / b = (1 / b) * u := by ring
    rw [hquot]
    nlinarith [mul_nonneg (show 0 ≤ (1 / b : ℝ) by positivity)
      (show 0 ≤ u - 1 by linarith)]
  have hbase' : (N : ℝ) * Real.exp (-(2 * b * u + a)) <
      1536 * (H * (1 / b + 1) + 1) * u * (rothNumberNat N : ℝ) := by
    calc
      _ < 512 * (H * (u / b + 1) + 1) * ((rothNumberNat N : ℝ) + 2) := hbase
      _ ≤ 512 * (H * (1 / b + 1) + 1) * u *
          (3 * (rothNumberNat N : ℝ)) :=
        mul_le_mul hpoly (by linarith) (by positivity) (by positivity)
      _ = _ := by ring
  have hmult := mul_lt_mul_of_pos_right hbase' (Real.exp_pos a)
  have hleft : Real.exp (-(2 * b * u + a)) * Real.exp a =
      Real.exp (-(2 * b * u)) := by rw [← Real.exp_add]; congr 1; ring
  have hmain : (N : ℝ) * Real.exp (-(2 * b * u)) <
      Real.exp (d * u) * (rothNumberNat N : ℝ) := by
    calc
      _ = (N : ℝ) * (Real.exp (-(2 * b * u + a)) * Real.exp a) :=
        congrArg (fun x : ℝ => (N : ℝ) * x) hleft.symm
      _ = ((N : ℝ) * Real.exp (-(2 * b * u + a))) * Real.exp a :=
        (mul_assoc _ _ _).symm
      _ < (1536 * (H * (1 / b + 1) + 1) * u *
          (rothNumberNat N : ℝ)) * Real.exp a := hmult
      _ = (M * u) * (rothNumberNat N : ℝ) := by dsimp [M]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_right hD hr0
  change (N : ℝ) * Real.exp (-C * u) ≤ _
  have hc : Real.exp (-C * u) * Real.exp (d * u) =
      Real.exp (-(2 * b * u)) := by
    rw [← Real.exp_add]
    congr 1
    dsimp [d]
    ring
  apply (mul_le_mul_iff_of_pos_right (Real.exp_pos (d * u))).mp
  calc
    _ = (N : ℝ) * (Real.exp (-C * u) * Real.exp (d * u)) := mul_assoc _ _ _
    _ = (N : ℝ) * Real.exp (-(2 * b * u)) :=
      congrArg (fun x : ℝ => (N : ℝ) * x) hc
    _ ≤ Real.exp (d * u) * (rothNumberNat N : ℝ) := hmain.le
    _ = _ := mul_comm _ _



theorem erdos_142_three_explicit (N : ℕ)
    (hN : cutoff (3801/12500) 5568331776000000000003 threeCoefficient ≤ N) :
    (N:ℝ)*exp (-threeCoefficient*sqrt (log (N:ℝ))) ≤ (Set.IsAPOfLengthFree.maxCard 3 N:ℝ) :=
  (roth_explicit _ _ _ uniform_density (by norm_num) (by norm_num) _ grid_coefficient_lt N hN).trans
    (by exact_mod_cast Erdos142Bridge.rothNumberNat_le_maxCard_three N)

theorem erdos_142_three_eventual :
    ∃ N₀ : ℕ, ∀ N ≥ N₀, (N:ℝ)*exp (-threeCoefficient*sqrt (log (N:ℝ))) ≤
      (Set.IsAPOfLengthFree.maxCard 3 N:ℝ) :=
  ⟨_,erdos_142_three_explicit⟩

/-- Formal values of the proposed Rankin coefficients for the specified densities. -/
def rankinProduct : ℝ := 8*log (3/2)*log (1904/579)*log 16
def rankinCoefficient (m : ℕ) (x : ℝ) : ℝ := m*exp (log x/m)

private lemma product_bounds :
    0 < rankinProduct ∧ rankinProduct ≤ 8*0.405466*1.19045*2.772589 := by
  have a : log (3/2:ℝ) < 0.405466 := log_upper (by norm_num) (by norm_num) 8
    (by norm_num [sum_range_succ,Nat.factorial])
  have b : log (1904/579:ℝ) < 1.19045 := log_upper (by norm_num) (by norm_num) 11
    (by norm_num [sum_range_succ,Nat.factorial])
  have c : log (16:ℝ) < 2.772589 := log_upper (by norm_num) (by norm_num) 17
    (by norm_num [sum_range_succ,Nat.factorial])
  have a' : 0 < log (3/2:ℝ) := log_pos (by norm_num)
  have b' : 0 < log (1904/579:ℝ) := log_pos (by norm_num)
  have c' : 0 < log (16:ℝ) := log_pos (by norm_num)
  unfold rankinProduct
  exact ⟨by positivity, mul_le_mul (mul_le_mul (mul_le_mul_of_nonneg_left a.le (by norm_num))
    b.le b'.le (by norm_num)) c.le c'.le (by norm_num)⟩

private lemma coefficient_lt {m : ℕ} {x y : ℝ} (hm : 0<m) (hx : 0<x) (hy : 0<y)
    (h : x < (y/m)^m) : rankinCoefficient m x < y := by
  have hm' : (0:ℝ)<m := by exact_mod_cast hm
  have hh := log_lt_log hx h
  rw [log_pow] at hh
  unfold rankinCoefficient
  rw [mul_comm,← lt_div_iff₀ hm']
  apply (lt_log_iff_exp_lt (div_pos hy hm')).mp
  exact (div_lt_iff₀ hm').2 (by linarith only [hh,mul_comm (m:ℝ) (log (y/m))])

theorem three_stage_coefficient_lt : rankinCoefficient 4 rankinProduct < 7.236 :=
  coefficient_lt (by decide) product_bounds.1 (by norm_num)
    (product_bounds.2.trans_lt (by norm_num))

theorem four_stage_coefficient_lt :
    rankinCoefficient 5 (2*rankinProduct*log 256) < 13 := by
  have d : log (256:ℝ) < 5.545178 := log_upper (by norm_num) (by norm_num) 24
    (by norm_num [sum_range_succ,Nat.factorial])
  have d' : 0 < log (256:ℝ) := log_pos (by norm_num)
  have h := mul_le_mul (mul_le_mul_of_nonneg_left product_bounds.2 (by norm_num : (0:ℝ)≤2))
    d.le d'.le (by norm_num)
  apply coefficient_lt (by decide) (by positivity [product_bounds.1]) (by norm_num)
  exact h.trans_lt (by norm_num)

/-- The nearby finite signed profile gives every coefficient strictly above
the exact rational benchmark, with an explicit cutoff. -/
theorem erdos_142_three_benchmark (C : ℝ) (hc : 2*sqrt (log ((579/1904:ℝ)⁻¹)) < C)
    (N : ℕ) (hN : cutoff (579/1904) 4779447370846479112296441125 C ≤ N) :
    (N:ℝ)*exp (-C*sqrt (log (N:ℝ))) ≤ (Set.IsAPOfLengthFree.maxCard 3 N:ℝ) :=
  (roth_explicit _ _ _ Near.Wide.benchmark_uniform_density (by norm_num) (by norm_num) _ hc N hN).trans
    (by exact_mod_cast Erdos142Bridge.rothNumberNat_le_maxCard_three N)


theorem benchmark_coefficient_lt : 2*sqrt (log ((579/1904:ℝ)⁻¹)) < 2.18212 ∧ (2.18212:ℝ)<2.1822 := by
  have h : log (1904/579:ℝ) < (2.18212/2)^2 :=
    log_upper (by norm_num) (by norm_num) 12 (by norm_num [sum_range_succ,Nat.factorial])
  have hs := sq_sqrt (log_nonneg (show 1≤(1904/579:ℝ) by norm_num))
  norm_num only [show (579/1904:ℝ)⁻¹=1904/579 by norm_num]
  exact ⟨by nlinarith,by norm_num⟩

theorem erdos_142_three_218212 (N : ℕ)
    (hN : cutoff (579/1904) 4779447370846479112296441125 2.18212 ≤ N) :
    (N:ℝ)*exp (-2.18212*sqrt (log (N:ℝ))) ≤ (Set.IsAPOfLengthFree.maxCard 3 N:ℝ) :=
  erdos_142_three_benchmark _ benchmark_coefficient_lt.1 N hN

open Erdos142WaveThree Erdos142WaveFour in
/-- A fixed-height, two-periodic modular quadratic in the specified rational
block. Every pointwise potential has zero eight-term stencil on it. -/
theorem quadratic_stencil_obstruction :
    ∃ (s : ℝ) (a : ℕ → ℝ), (∀ j, signedGeometry.mem s (a j) (a j)) ∧
      (∀ j, j+3<9 → ModOne (diff 3 a j) 0) ∧ diff 3 a 0 ≠ 0 ∧
      (∀ f : ℝ×ℝ → ℝ, stencil true (fun j => f (s,a j)) = 0) := by
  let s : ℝ := 40001/121856
  let a (j : ℕ) : ℝ := if j%2=0 then -(1/8) else 1/8
  let i : Fin 30464 := ⟨20000,by decide⟩
  have hs : Cell 60928 (1/30464000000) i s := by norm_num [Cell,i,s]
  have hl : widths.L i = (2760000/6823936:ℚ) := by decide +kernel
  have hw : widths.W i = (2731136/6823936:ℚ) := by decide +kernel
  have h₀ : LowerArc (widths.L i) (widths.W i) (-(1/8)) := by
    rw [hl,hw]
    norm_num [LowerArc]
  have h₁ : LowerArc (widths.L i) (widths.W i) (1/8) := by
    rw [hl,hw]
    norm_num [LowerArc]
  refine ⟨s,a,?_,?_,?_,?_⟩
  · intro j
    refine Or.inl ⟨i,hs,?_,rfl⟩
    dsimp only [a]
    split <;> assumption
  · intro j hj
    have hj' : j≤5 := by omega
    refine ⟨if j%2=0 then 1 else -1,?_⟩
    interval_cases j <;> norm_num [diff,a]
  · norm_num [diff,a]
  · intro f
    norm_num [stencil,a]
    ring


open Erdos142WaveThree Erdos142WaveFour in
/-- Direct test of the actual Wave Five residue multiplier and stencil. An
affine angular orbit on one retained height slice gives stencil value -3. -/
theorem wave_five_residue_counterexample :
    ∃ (s : ℝ) (a : ℕ → ℝ), (∀ j < 9, signedGeometry.mem s (a j) (a j)) ∧
      (∀ j, ModOne (diff 3 a j) 0) ∧
      diff 3 (fun j => Int.fract (8*a j)) 0 = -1 ∧
      stencil true (fun j => (Int.fract (8*a j))^2) = -3 := by
  let s : ℝ := 40001/121856
  let a (j : ℕ) : ℝ := ((j:ℝ)-3)/32
  let i : Fin 30464 := ⟨20000,by decide⟩
  have hs : Cell 60928 (1/30464000000) i s := by norm_num [Cell,i,s]
  have hl : widths.L i = (2760000/6823936:ℚ) := by decide +kernel
  have hw : widths.W i = (2731136/6823936:ℚ) := by decide +kernel
  refine ⟨s,a,?_,?_,?_,?_⟩
  · intro j hj
    refine Or.inl ⟨i,hs,?_,rfl⟩
    have hj' : (j:ℝ) ≤ 8 := by exact_mod_cast (show j≤8 by omega)
    rw [hl,hw]
    norm_num [LowerArc,a]
    constructor <;> linarith [Nat.cast_nonneg (α := ℝ) j]
  · intro j
    refine ⟨0,?_⟩
    simp [diff,a]
    ring
  · norm_num [diff,a,Int.fract]
  · norm_num [stencil,a,Int.fract]


end
end Erdos142WaveSix
