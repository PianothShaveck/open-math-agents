module

public import WaveFourEnergy
public import WaveThreeSheets

@[expose] public section

namespace Erdos142WaveFour

open Erdos142WaveThree Finset
open scoped Classical

lemma residue_radix {L m d Q : ℕ} (hL : 0 < L) (hm : 0 < m)
    (t : Fin d → ZMod (L*m^d)) (i : Fin d) (a : ℕ) :
    ModOne (Int.fract ((Q : ℝ)*radix L m d t a i))
      ((Q : ℝ)*grid L (m^d) (t i) + ((Q : ℝ)/(m : ℝ)^(i.val+1))*(a : ℝ)) := by
  refine (((radix_modOne hL hm t a i).mul (Q : ℤ)).fract).congr ?_ ?_
  · simp only [Int.cast_natCast]
  · push_cast
    ring

lemma band_select (B : GridBlock) (Q N m d S M : ℕ) (hm : 0 < m) (hS : 0 < S)
    (U : Finset ℕ) (hU : U ⊆ Icc 1 M) :
    ∃ V : Finset ℕ, ∃ t : Fin d → ZMod (B.L*m^d), ∃ l : ℝ, V ⊆ Icc 1 N ∧
      (∀ a ∈ V, ∀ i, B.Has (radix B.L m d t a i)) ∧
      (∀ a ∈ V, ∃ b ∈ U,
        l+16*(b : ℝ)/(S : ℝ) ≤ energy Q (radix B.L m d t) a ∧
        energy Q (radix B.L m d t) a < l+16*(b : ℝ)/(S : ℝ)+1/(S : ℝ)) ∧
      (N : ℝ)*B.density^d*U.card / ((S : ℝ)*d+16*(M : ℝ)+1) ≤ (V.card : ℝ) := by
  let : NeZero (B.L*m^d) := ⟨(Nat.mul_pos B.positive (pow_pos hm d)).ne'⟩
  obtain ⟨T,t,hT,hcard,hB⟩ := choose_coordinates B (m^d) (pow_pos hm d)
    (fun i a => (radixCoeff B.L m d i * a : ℕ)) (Icc 1 N)
  let E := energy Q (radix B.L m d t)
  let bkt (a : ℕ) := ⌊(S : ℝ)*E a⌋₊
  let K := S*d+16*M+1
  have hK : (K : ℝ) = (S : ℝ)*d+16*(M : ℝ)+1 := by simp [K]
  have hs : (0 : ℝ) < S := by exact_mod_cast hS
  have hlim (a : ℕ) (_ : a ∈ T) : bkt a+16*M < K := by
    have hfloor := Nat.floor_le (mul_nonneg hs.le (energy_bounds Q (radix B.L m d t) a).1)
    have hu := mul_le_mul_of_nonneg_left (energy_bounds Q (radix B.L m d t) a).2 hs.le
    have hn : (bkt a : ℝ) ≤ (S : ℝ)*d := hfloor.trans hu
    have : (bkt a : ℝ)+16*(M : ℝ) < (K : ℝ) := by rw [hK]; linarith
    exact_mod_cast this
  obtain ⟨q,hq⟩ := translate_buckets bkt hU hlim (by dsimp [K]; omega)
  let V := T.filter fun a => ∃ b ∈ U, q+16*b=bkt a+16*M
  have hVT : V ⊆ T := filter_subset _ _
  let l : ℝ := ((q : ℝ)-16*(M : ℝ))/(S : ℝ)
  refine ⟨V,t,l,hVT.trans hT,fun a ha i => hB a (hVT ha) i,?_,?_⟩
  · intro a ha
    obtain ⟨b,hb,he⟩ := (mem_filter.mp ha).2
    refine ⟨b,hb,?_⟩
    have he' : (q : ℝ)+16*(b : ℝ) = (bkt a : ℝ)+16*(M : ℝ) := by exact_mod_cast he
    have hh : l+16*(b : ℝ)/(S : ℝ) = (bkt a : ℝ)/(S : ℝ) := by
      dsimp [l]
      rw [← add_div]
      congr 1
      linarith
    rw [hh]
    exact bucket_bounds _ hs (E a) (energy_bounds _ _ _).1
  · have hKpos : 0 < (K : ℝ) := by rw [hK]; positivity
    rw [← hK, div_le_iff₀ hKpos, mul_comm _ (K : ℝ), mul_comm _ (U.card : ℝ),
      mul_comm (N : ℝ)]
    exact (mul_le_mul_of_nonneg_left (by simpa using hcard) (Nat.cast_nonneg U.card)).trans
      (by exact_mod_cast hq)

def intervalBlock (D : ℕ) (hD : 0 < D) : GridBlock where
  L := D
  positive := hD
  cells := {0}
  bounded := by simpa

lemma intervalBlock_density (D : ℕ) (hD : 0 < D) :
    (intervalBlock D hD).density = 1/(D : ℝ) := by simp [intervalBlock, GridBlock.density]

lemma intervalBlock_bound {D : ℕ} (hD : 0 < D) {x : ℝ} (hx : 0 ≤ x)
    (h : (intervalBlock D hD).Has x) : x < 1/(D : ℝ) := by
  have hD' : (0 : ℝ) < D := by exact_mod_cast hD
  have he : ⌊(D : ℝ)*x⌋₊ < 1 := by simpa [GridBlock.Has, intervalBlock] using h
  exact (lt_div_iff₀ hD').2 (by
    have := (Nat.floor_lt (mul_nonneg hD'.le hx)).1 he
    simpa only [Nat.cast_one, mul_comm] using this)

private lemma terminal_descend {R r k M m d : ℕ} {a : ℕ → ℕ} {x : Fin d → ℕ → ℝ}
    {s : Fin d → ℝ} {l : ℝ}
    (hr : r ≤ R) (hR : R ≤ 4) (hk : 2*R < k) (hm : 0 < m) (hM : 2^R*M < m^d)
    (ha : ∀ j < k, a j ≤ M)
    (ht : ∀ i, ∀ j < k, ModOne (x i j) (s i + (1/(m : ℝ)^(i.val+1))*(a j : ℝ)))
    (hx : ∀ i, ∀ j < k, 0 ≤ x i j ∧ x i j < 1/(2 : ℝ)^R)
    (he : ∀ j < k, l ≤ ∑ i, (x i j)^2 ∧
      (∑ i, (x i j)^2) < l+1/((2 : ℝ)^(2*R-1)*(m : ℝ)^2))
    (h : ∀ j, j+(r+1) < k → diff (r+1) (fun i => (a i : ℤ)) j = 0) :
    ∀ j < k, a j = a 0 := by
  induction r with
  | zero =>
    exact fun j hj => Int.ofNat_inj.mp (diff_zero_of_first (fun i => (a i : ℤ)) h j hj)
  | succ r ih =>
    have hpow : (2 : ℝ)^(r+1) ≤ 2^R := pow_le_pow_right₀ (by norm_num) hr
    have hpow' : 2^(r+1)*1*M < m^d := by
      simpa using (Nat.mul_le_mul_right M (Nat.pow_le_pow_right (by decide : 0 < 2) hr)).trans_lt hM
    have hsmall : (2 : ℝ)^(2*(r+1)-1)*(1/((2 : ℝ)^(2*R-1)*(m : ℝ)^2)) ≤ 1/(m : ℝ)^2 := by
      have H : (2 : ℝ)^(2*(r+1)-1) ≤ 2^(2*R-1) := pow_le_pow_right₀ (by norm_num) (by omega)
      rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
      simpa only [one_mul] using mul_le_mul_of_nonneg_right H (sq_nonneg (m : ℝ))
    have htop : diff (r+1) (fun i => (a i : ℤ)) 0 = 0 := by
      refine band_eliminate (r := r+1) (Q := 1) (d := d) (M := M) (s := s)
        (by omega) (by omega) hm (by decide) hpow' ha ?_ ?_ he hsmall
      · intro i
        refine diff_res_lift (a := fun i => (a i : ℤ)) (by simpa only [Int.cast_natCast] using ht i)
          (hx i) ?_ h
        rwa [mul_one_div, div_le_one (by positivity)]
      · simpa only [Nat.cast_one] using ht
    exact ih (by omega) (lower_diff_of_head h htop)

theorem interval_finite (R k M m d : ℕ) (hR : 1 ≤ R ∧ R ≤ 4) (hk : 2*R < k)
    (hm : 0 < m) (hM : 2^R*M < m^d) :
    ∃ V : Finset ℕ, V ⊆ Icc 1 M ∧ DegreeFree R k V ∧
      (M : ℝ)*(1/(2 : ℝ)^R)^d / (((2 : ℝ)^(2*R-1))*(m : ℝ)^2*d+17) ≤ (V.card : ℝ) := by
  let B := intervalBlock (2^R) (pow_pos (by decide) _)
  let S := 2^(2*R-1)*m^2
  have hs : 0 < S := by dsimp [S]; positivity
  obtain ⟨V,t,l,hV,hB,hb,hd⟩ := band_select B 1 M m d S 1 hm hs {1} (by simp)
  have hD : B.density = 1/(2 : ℝ)^R := by
    rw [intervalBlock_density]
    norm_cast
  rw [hD] at hd
  simp only [card_singleton, Nat.cast_one, mul_one] at hd
  have hSr : (S : ℝ) = (2 : ℝ)^(2*R-1)*(m : ℝ)^2 := by norm_cast
  rw [hSr, add_assoc] at hd
  refine ⟨V,hV,?_,by simpa only [show (16 : ℝ) + 1 = 17 by norm_num] using hd⟩
  intro a ha h
  let x (i : Fin d) (j : ℕ) := Int.fract (radix B.L m d t (a j) i)
  let base : ℝ := l+16/(S : ℝ)
  apply terminal_descend (R := R) (M := M) (d := d) (m := m) (x := x)
    (l := base) (s := fun i => grid B.L (m^d) (t i)) le_rfl hR.2 hk hm hM
    (fun j hj => (mem_Icc.mp (hV (ha j hj))).2) ?_ ?_ ?_ h
  · intro i j _
    simpa only [Nat.cast_one, one_mul] using residue_radix (Q := 1) B.positive hm t i (a j)
  · intro i j hj
    let : NeZero (B.L*m^d) := ⟨(Nat.mul_pos B.positive (pow_pos hm d)).ne'⟩
    obtain ⟨lo,hi⟩ := grid_mem B.L (m^d) (t i + (radixCoeff B.L m d i * a j : ℕ))
    change 0 ≤ radix B.L m d t (a j) i at lo
    change radix B.L m d t (a j) i < 1 at hi
    dsimp [x]
    rw [Int.fract_eq_self.mpr ⟨lo,hi⟩]
    refine ⟨lo, ?_⟩
    have hh := intervalBlock_bound (pow_pos (by decide : 0 < (2 : ℕ)) R) lo (hB _ (ha j hj) i)
    simpa only [Nat.cast_pow, Nat.cast_ofNat] using hh
  · intro j hj
    obtain ⟨b,hb,he⟩ := hb _ (ha j hj)
    have heq : b = 1 := mem_singleton.mp hb
    subst b
    rw [← hSr]
    simpa only [base, energy, x, Nat.cast_one, one_mul, mul_one] using he

end Erdos142WaveFour
