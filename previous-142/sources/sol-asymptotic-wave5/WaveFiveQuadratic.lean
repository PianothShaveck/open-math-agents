module

public import WaveFiveEnergy
public import WaveFiveQuadraticBlock
public import WaveFourQuadratic

@[expose] public section

namespace Erdos142WaveFive

open Erdos142WaveThree Erdos142WaveFour Finset
open scoped Classical

private lemma window_lift {k d : ℕ} (hk : 9 ≤ k) (x : Fin d → ℕ → ℝ) (l : ℝ)
    (hx : ∀ i, ∀ j < k, 0 ≤ x i j ∧ x i j < 1 ∧ quadraticGrid.Has (x i j))
    (hquad : ∀ i j, j+3 < k → ModOne (diff 3 (x i) j) 0)
    (hE : ∀ j < k, l ≤ ∑ i, (Int.fract (8*x i j))^2 ∧
      (∑ i, (Int.fract (8*x i j))^2) < l+1/23000000) :
    ∀ i j, j+3 < k → diff 3 (fun n => Int.fract (8*x i n)) j = 0 := by
  intro i j hj
  let v := min j (k-9)
  have hv : v ≤ j := Nat.min_le_left _ _
  have hv' : v ≤ k-9 := Nat.min_le_right _ _
  have hjv : j-v < 6 := by omega
  let z (i : Fin d) (r : ℕ) := Int.fract (8*x i (v+r))
  let E (r : ℕ) := ∑ i, (z i r)^2
  let P (i : Fin d) := stencil true (fun r => (z i r)^2)
  have pot (i : Fin d) := quadratic_nine_potential (fun r => x i (v+r))
    (fun r hr => hx i (v+r) (by omega)) (fun r hr => by
      rw [diff_shift]
      exact hquad i (v+r) (by omega))
  have hp (i : Fin d) : 0 ≤ P i := by
    rcases pot i with h | ⟨_,h⟩
    · change 1/196608 < P i at h
      linarith
    · change P i = 48*(diff 2 (z i) 0)^2 at h
      rw [h]
      positivity
  have hsum : (∑ i, P i) < 1/196608 := by
    calc
      _ = stencil true E := (stencil_sum _ _).symm
      _ < 8*(1/23000000) := stencil_band true 9 (by decide) E _ l
        (fun r hr => hE (v+r) (by omega))
      _ ≤ _ := by norm_num
  rcases pot i with h | ⟨h,_⟩
  · change 1/196608 < P i at h
    exact ((h.trans_le (single_le_sum (fun q _ => hp q) (mem_univ i))).not_ge hsum.le).elim
  · have hh := h (j-v) hjv
    rw [diff_shift 3 v (j-v) (fun n => Int.fract (8*x i n)), Nat.add_sub_of_le hv] at hh
    exact hh

private lemma quadratic_band_free {k N m d : ℕ} (hk : 9 ≤ k) (hm : 0 < m)
    (hN : 32*N < m^d) (U V : Finset ℕ) (t : Fin d → ZMod (quadraticGrid.L*m^d)) (l : ℝ)
    (hU : U ⊆ Icc 1 (m^2)) (hfree : DegreeFree 4 k U) (hV : V ⊆ Icc 1 N)
    (hB : ∀ a ∈ V, ∀ i, quadraticGrid.Has (radix quadraticGrid.L m d t a i))
    (hb : ∀ a ∈ V, ∃ b ∈ U,
      l+16*(b : ℝ)/(quadraticScale*m^2 : ℕ) ≤ energy 8 (radix quadraticGrid.L m d t) a ∧
      energy 8 (radix quadraticGrid.L m d t) a <
        l+16*(b : ℝ)/(quadraticScale*m^2 : ℕ)+1/(quadraticScale*m^2 : ℕ)) :
    DegreeFree 2 k V := by
  intro a ha hq
  let x (i : Fin d) (j : ℕ) := radix quadraticGrid.L m d t (a j) i
  let z (i : Fin d) (j : ℕ) := Int.fract (8*x i j)
  let E (j : ℕ) := ∑ i, (z i j)^2
  let S : ℝ := (quadraticScale*m^2 : ℕ)
  let b (j : ℕ) := if hj : j < k then (hb _ (ha j hj)).choose else 0
  have hb' (j : ℕ) (hj : j < k) :
      b j ∈ U ∧ l+16*(b j : ℝ)/S ≤ E j ∧ E j < l+16*(b j : ℝ)/S+1/S := by
    simp only [b, dif_pos hj]
    exact (hb _ (ha j hj)).choose_spec
  have hSr : S = 400000000*(m : ℝ)^2 := by simp [S, quadraticScale]
  have hS : 0 < S := by rw [hSr]; positivity
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hm2 : (1 : ℝ) ≤ (m : ℝ)^2 := by nlinarith
  have hW (j : ℕ) (hj : j < k) : l ≤ E j ∧ E j < l+1/23000000 := by
    obtain ⟨hmem,hlo,hhi⟩ := hb' j hj
    have hlabel : (b j : ℝ) ≤ (m : ℝ)^2 := by
      exact_mod_cast (mem_Icc.mp (hU hmem)).2
    refine ⟨(le_add_of_nonneg_right (by positivity)).trans hlo, hhi.trans ?_⟩
    have hu : (16*(b j : ℝ)+1)/S ≤ (17 : ℝ)/400000000 := by
      apply (div_le_iff₀ hS).2
      rw [hSr]
      linarith
    have hh := hu.trans_lt (by norm_num : (17 : ℝ)/400000000 < 1/23000000)
    linarith [show (16*(b j : ℝ)+1)/S = 16*(b j : ℝ)/S+1/S by ring]
  have hx (i : Fin d) (j : ℕ) (hj : j < k) :
      0 ≤ x i j ∧ x i j < 1 ∧ quadraticGrid.Has (x i j) := by
    let : NeZero (quadraticGrid.L*m^d) := ⟨(Nat.mul_pos quadraticGrid.positive (pow_pos hm d)).ne'⟩
    have H := grid_mem quadraticGrid.L (m^d)
      (t i + (radixCoeff quadraticGrid.L m d i * a j : ℕ))
    exact ⟨H.1,H.2,hB _ (ha j hj) i⟩
  have hmodx (i : Fin d) (j : ℕ) :
      ModOne (x i j) (grid quadraticGrid.L (m^d) (t i) +
        (1/(m : ℝ)^(i.val+1))*(a j : ℝ)) := by
    simpa only [one_div, inv_mul_eq_div] using radix_modOne quadraticGrid.positive hm t (a j) i
  have hmodz (i : Fin d) (j : ℕ) :
      ModOne (z i j) (8*grid quadraticGrid.L (m^d) (t i) +
        (8/(m : ℝ)^(i.val+1))*(a j : ℝ)) := by
    simpa only [Nat.cast_ofNat] using residue_radix (Q := 8) quadraticGrid.positive hm t i (a j)
  have hmodq (i : Fin d) (j : ℕ) (hj : j+3 < k) : ModOne (diff 3 (x i) j) 0 := by
    refine (diff_modOne 3 hj (fun n _ => hmodx i n)).congr rfl ?_
    rw [show (3 : ℕ) = 2+1 by decide, diff_offset]
    have cast_seq : (fun n => (a n : ℝ)) = fun n => ((a n : ℤ) : ℝ) :=
      funext fun n => (Int.cast_natCast (a n)).symm
    rw [cast_seq, ← diff_cast, hq j hj, Int.cast_zero, mul_zero]
  have hz := window_lift hk x l hx hmodq hW
  have hEt (j : ℕ) (hj : j+5 < k) : diff 5 E j = 0 := by
    change diff 5 (fun j => ∑ i, (z i j)^2) j = 0
    rw [diff_sum]
    exact sum_eq_zero fun i _ => square_next 2 j (z i) (fun v hv => hz i _ (by omega))
  have hlabel := hfree b (fun j hj => (hb' j hj).1)
    (labels_degree (r := 4) hS (by norm_num) (fun j hj => (hb' j hj).2) hEt)
  let l' := l+16*(b 0 : ℝ)/S
  have hE (j : ℕ) (hj : j < k) : l' ≤ E j ∧ E j < l'+1/S := by
    simpa only [hlabel j hj] using (hb' j hj).2
  have haN (j : ℕ) (hj : j < k) : a j ≤ N := (mem_Icc.mp (hV (ha j hj))).2
  have h₁ : diff 2 (fun j => (a j : ℤ)) 0 = 0 := by
    apply band_eliminate (r := 2) (Q := 8) (s := fun i => 8*grid quadraticGrid.L (m^d) (t i))
      (by decide) (by omega) hm (by decide) hN haN hz (fun i j _ => hmodz i j) hE
    change (2 : ℝ)^3*(1/S) ≤ 1/(m : ℝ)^2
    norm_num only [show (2 : ℝ)^3=8 by norm_num]
    have H : 8/S ≤ 1/(m : ℝ)^2 := by
      have heq : 8/S = (8/400000000 : ℝ)*(1/(m : ℝ)^2) := by rw [hSr]; ring
      rw [heq]
      nlinarith [show 0 ≤ 1/(m : ℝ)^2 by positivity]
    simpa only [mul_one_div] using H
  have h₂ := lower_diff_of_head hq h₁
  have hz' (i : Fin d) : ∀ j, j+2 < k → diff 2 (z i) j = 0 := by
    exact diff_res_lift (r := 1) (a := fun j => (a j : ℤ))
      (by simpa only [Int.cast_natCast] using fun j (_ : j < k) => hmodz i j)
      (fun j hj => by
        obtain ⟨h₀,h₁,h₂⟩ := hx i j hj
        exact quadraticGrid_residue_bound h₀ h₁ h₂) (by norm_num) h₂
  have h₀ : diff 1 (fun j => (a j : ℤ)) 0 = 0 := by
    apply band_eliminate (r := 1) (Q := 8) (s := fun i => 8*grid quadraticGrid.L (m^d) (t i))
      (by decide) (by omega) hm (by decide) (by omega : 2^1*8*N < m^d) haN hz'
      (fun i j _ => hmodz i j) hE
    rw [show (2*1-1 : ℕ) = 1 by decide, pow_one]
    have heq : 2/S = (2/400000000 : ℝ)*(1/(m : ℝ)^2) := by rw [hSr]; ring
    rw [mul_one_div, heq]
    nlinarith [show 0 ≤ 1/(m : ℝ)^2 by positivity]
  exact fun j hj => Int.ofNat_inj.mp (diff_zero_of_first _ (lower_diff_of_head h₂ h₀) j hj)

theorem quadratic_nine_finite {k : ℕ} (hk : 9 ≤ k) (N m d : ℕ) (hm : 0 < m)
    (hN : 32*N < m^d) (U : Finset ℕ) (hU : U ⊆ Icc 1 (m^2)) (hf : DegreeFree 4 k U) :
    ∃ V : Finset ℕ, V ⊆ Icc 1 N ∧ DegreeFree 2 k V ∧
      (N : ℝ)*(1723/6144)^d*U.card /
        ((quadraticScale : ℝ)*(m : ℝ)^2*d+16*(m : ℝ)^2+1) ≤ (V.card : ℝ) := by
  have hs : 0 < quadraticScale*m^2 := Nat.mul_pos (by decide) (pow_pos hm _)
  obtain ⟨V,t,l,hV,hB,hb,hcard⟩ := band_select quadraticGrid 8 N m d
    (quadraticScale*m^2) (m^2) hm hs U hU
  refine ⟨V,hV,quadratic_band_free hk hm hN U V t l hU hf hV hB hb,?_⟩
  simpa only [quadraticGrid_density, Nat.cast_mul, Nat.cast_pow] using hcard

end Erdos142WaveFive
