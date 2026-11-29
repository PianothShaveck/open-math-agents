module

public import WaveFourInterval
public import WaveFourAnalytic
public import Mathlib.Analysis.Real.Sqrt

@[expose] public section

namespace Erdos142WaveFour

open Erdos142WaveThree Finset Real

private lemma degree_one_apFree {k : ℕ} {U : Finset ℕ} (hk : 1 < k)
    (hu : DegreeFree 1 k U) : (U : Set ℕ).IsAPOfLengthFree k := by
  intro W hUW hW
  exfalso
  obtain ⟨c,e,hAP⟩ := hW
  let a (j : ℕ) := c+j*e
  have ha (j : ℕ) (hj : j < k) : a j ∈ U := hUW (by
    rw [hAP.eq]
    exact ⟨j, by exact_mod_cast hj, by simp [a]⟩)
  have hdiff (j : ℕ) (_ : j+1+1 < k) : diff 2 (fun n => (a n : ℤ)) j = 0 := by
    rw [diff_second]
    simp only [second, a, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat]
    ring
  have he := hu a ha hdiff 1 hk
  simp only [a, zero_mul, add_zero, one_mul] at he
  have he' : e = 0 := by omega
  have hsing : W = {c} := by
    rw [hAP.eq, he']
    ext n
    simp only [nsmul_zero, add_zero, Set.mem_ofPred_eq, Set.mem_singleton_iff]
    exact ⟨fun ⟨_,_,h⟩ => h.symm, fun h => ⟨0, by exact_mod_cast (by omega : 0 < k), h.symm⟩⟩
  have hh := hAP.card
  rw [hsing] at hh
  simp at hh
  have hk' : (1 : ℕ∞) < (k : ℕ∞) := by exact_mod_cast hk
  exact (ne_of_lt hk') hh

noncomputable def behrendRoot (N : ℕ) : ℝ := sqrt (2*log 2*log (3*(N : ℝ)))

/-- The classical Behrend leading coefficient with an explicit prefactor. -/
noncomputable def behrendBound (N : ℕ) : ℝ :=
  let z := behrendRoot N
  (N : ℝ)*exp (-2*z)/(152*(z/log 2+1))

lemma behrend_exponent_eq (N : ℕ) :
    2*behrendRoot N = (2*sqrt (2*log 2))*sqrt (log (3*(N : ℝ))) := by
  have hA : 0 < log (2 : ℝ) := log_pos (by norm_num)
  rw [behrendRoot, sqrt_mul (by positivity)]
  ring

private lemma behrend_of_length (k N : ℕ) (hk : 3 ≤ k) (hN : 1 ≤ N) :
    behrendBound N ≤ (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  let A := log 2
  let L := log (3*(N : ℝ))
  let z := behrendRoot N
  have hA : 0 < A := log_pos (by norm_num)
  have hNr : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hL : 0 < L := log_pos (by linarith)
  have hz : 0 < z := sqrt_pos.2 (show 0 < 2*A*L by positivity)
  have hzs : z^2 = 2*A*L := sq_sqrt (show 0 ≤ 2*A*L by positivity)
  let d := ⌈z/A⌉₊
  obtain ⟨hd, hdR, hdlo, hdhi⟩ := ceil_dimension z A hz hA
  change 0 < d at hd
  change (1 : ℝ) ≤ d at hdR
  have hdR' : (0 : ℝ) < d := zero_lt_one.trans_le hdR
  obtain ⟨m,hm,hcap,hlog⟩ := radixCeilLog (3*N) d (by omega) hd
  have hg : (1/2 : ℝ)*exp (-z) ≤ (1/2 : ℝ)^d :=
    density_ceil (1/2) A z (by norm_num) hA (by dsimp [A]; norm_num) hz
  have hcross : 2*(L/(d : ℝ)) ≤ z := by
    rw [← mul_div_assoc, div_le_iff₀ hdR']
    apply (mul_le_mul_iff_right₀ hA).mp
    calc
      _ = z^2 := by rw [hzs]; ring
      _ = z*z := by ring
      _ ≤ z*(A*(d : ℝ)) := mul_le_mul_of_nonneg_left hdlo hz.le
      _ = _ := by ring
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hms : (m : ℝ)^2 ≤ 4*exp z := by
    apply (log_le_log_iff (by positivity) (by positivity : 0 < 4*exp z)).mp
    rw [log_pow, log_mul (by norm_num) (exp_pos _).ne', log_exp,
      show (4 : ℝ) = 2^2 by norm_num, log_pow]
    norm_num only [Nat.cast_ofNat]
    have hlog' : log (m : ℝ) ≤ A + L/(d : ℝ) := by
      simpa only [A,L,Nat.cast_mul,Nat.cast_ofNat] using hlog
    change _ ≤ 2*A+z
    linarith
  obtain ⟨U,hU,hfree,hcard⟩ := interval_finite 1 k N m d (by decide) (by omega) hm
    (by
      have hsmall : 2 * N < 3 * N := by omega
      simpa only [pow_one] using hsmall.trans_le hcap)
  norm_num at hcard
  have hmone : (1 : ℝ) ≤ (m : ℝ)^2 := by nlinarith
  let D := 76*(z/A+1)
  have hD : 0 < D := by dsimp [D]; positivity
  have hden : 2*(m : ℝ)^2*d+17 ≤ D*exp z := by
    change (d : ℝ) ≤ z/A+1 at hdhi
    calc
      _ ≤ 19*(m : ℝ)^2*d := by
        have h := one_le_mul_of_one_le_of_one_le hmone hdR
        linarith [show (19 : ℝ)*(m : ℝ)^2*d =
          2*(m : ℝ)^2*d+17*((m : ℝ)^2*d) by ring]
      _ ≤ 19*(4*exp z)*(z/A+1) := by gcongr
      _ = _ := by dsimp [D]; ring
  have hnum := mul_le_mul_of_nonneg_left hg (Nat.cast_nonneg N)
  have hc : exp (-2*z)*exp z = exp (-z) := by rw [← exp_add]; congr 1; ring
  calc
    behrendBound N = (N : ℝ)*((1/2)*exp (-z))/(D*exp z) := by
      change (N : ℝ)*exp (-2*z)/(152*(z/A+1)) = _
      have hdenom : 0 < (152 : ℝ)*(z/A+1) := by positivity
      apply (div_eq_div_iff hdenom.ne' (mul_pos hD (exp_pos _)).ne').mpr
      calc
        _ = (N : ℝ)*D*(exp (-2*z)*exp z) := by ring
        _ = _ := by rw [hc]; dsimp [D]; ring
    _ ≤ (U.card : ℝ) := (div_le_div₀ (by positivity) hnum (by positivity) hden).trans hcard
    _ ≤ _ := by exact_mod_cast le_maxCard U hU (degree_one_apFree (by omega) hfree)

theorem erdos_142_three_behrend (N : ℕ) (hN : 1 ≤ N) :
    behrendBound N ≤ (Set.IsAPOfLengthFree.maxCard 3 N : ℝ) :=
  behrend_of_length 3 N le_rfl hN

theorem erdos_142_four_behrend (N : ℕ) (hN : 1 ≤ N) :
    behrendBound N ≤ (Set.IsAPOfLengthFree.maxCard 4 N : ℝ) :=
  behrend_of_length 4 N (by decide) hN

end Erdos142WaveFour
