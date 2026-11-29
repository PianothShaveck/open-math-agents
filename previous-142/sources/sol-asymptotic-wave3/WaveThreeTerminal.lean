module

public import WaveThreeGrid

@[expose] public section

namespace Erdos142WaveThree

open Finset
open scoped BigOperators Classical

def second {A : Type*} [Ring A] (a : ℕ → A) (j : ℕ) : A :=
  a (j+2) - 2 * a (j+1) + a j

def third {A : Type*} [Ring A] (a : ℕ → A) (j : ℕ) : A :=
  second a (j+1) - second a j

def QuadFree (k : ℕ) (S : Finset ℕ) : Prop :=
  ∀ a : ℕ → ℕ, (∀ j < k, a j ∈ S) →
    (∀ j, j+3 < k → third (fun n => (a n : ℤ)) j = 0) →
    a 1 = a 0 ∧ a 2 = a 0

lemma ModOne.trans {a b c : ℝ} (h : ModOne a b) (h' : ModOne b c) : ModOne a c := by
  obtain ⟨n, hn⟩ := h
  obtain ⟨m, hm⟩ := h'
  exact ⟨m+n, by push_cast; linarith⟩

lemma ModOne.congr {a b c d : ℝ} (h : ModOne a b) (ha : a = c) (hb : b = d) :
    ModOne c d := ha ▸ hb ▸ h

lemma modOne_second {x : ℕ → ℝ} {a : ℕ → ℤ} {s D : ℝ} {j : ℕ}
    (h₀ : ModOne (x j) (s + (a j : ℝ)/D))
    (h₁ : ModOne (x (j+1)) (s + (a (j+1) : ℝ)/D))
    (h₂ : ModOne (x (j+2)) (s + (a (j+2) : ℝ)/D)) :
    ModOne (second x j) (((second a j : ℤ) : ℝ)/D) := by
  refine ((h₂.sub (h₁.mul 2)).add h₀).congr ?_ ?_
  · simp [second]
  · simp only [second, Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_ofNat]
    ring

lemma modOne_difference {x y s D : ℝ} {a b q : ℤ}
    (hx : ModOne x (s + (a : ℝ)/D)) (hy : ModOne y (s + (b : ℝ)/D)) :
    ModOne (Int.fract ((q : ℝ)*y) - Int.fract ((q : ℝ)*x))
      (((q*(b-a) : ℤ) : ℝ)/D) := by
  refine ((hy.mul q).fract.sub (hx.mul q).fract).congr rfl ?_
  push_cast
  ring

lemma modOne_res_second {x : ℕ → ℝ} {a : ℕ → ℤ} {s D : ℝ} {j : ℕ} (q : ℤ)
    (h₀ : ModOne (x j) (s + (a j : ℝ)/D))
    (h₁ : ModOne (x (j+1)) (s + (a (j+1) : ℝ)/D))
    (h₂ : ModOne (x (j+2)) (s + (a (j+2) : ℝ)/D)) :
    ModOne (second (fun n => Int.fract ((q : ℝ)*x n)) j)
      (((q*second a j : ℤ) : ℝ)/D) := by
  refine (((h₂.mul q).fract.sub ((h₁.mul q).fract.mul 2)).add (h₀.mul q).fract).congr ?_ ?_
  · simp [second]
  · simp only [second, Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_ofNat]
    ring

lemma modOne_eq_int {x : ℝ} (h : ModOne x 0) : ∃ n : ℤ, x = (n : ℝ) := by
  simpa [ModOne] using h

noncomputable def stencil (eight : Bool) (z : ℕ → ℝ) : ℝ :=
  if eight then z 0 - z 1 - 3*z 2 + 3*z 3 + 3*z 4 - 3*z 5 - z 6 + z 7
  else z 4 - 4*z 3 + 6*z 2 - 4*z 1 + z 0

lemma stencil_sum {d : ℕ} (eight : Bool) (f : Fin d → ℕ → ℝ) :
    stencil eight (fun j => ∑ i, f i j) = ∑ i, stencil eight (f i) := by
  cases eight <;> simp [stencil, sum_add_distrib, sum_sub_distrib, mul_sum]

lemma stencil_band (eight : Bool) (k : ℕ) (hk : (if eight then 8 else 5) ≤ k)
    (z : ℕ → ℝ) (w lo : ℝ) (h : ∀ j < k, lo ≤ z j ∧ z j < lo+w) :
    stencil eight z < 8*w := by
  cases eight
  · have h₀ := h 0 (by simp at hk; omega)
    have h₁ := h 1 (by simp at hk; omega)
    have h₂ := h 2 (by simp at hk; omega)
    have h₃ := h 3 (by simp at hk; omega)
    have h₄ := h 4 (by simp at hk; omega)
    simp only [stencil, Bool.false_eq_true, ↓reduceIte]
    linarith
  · have h₀ := h 0 (by simp at hk; omega)
    have h₁ := h 1 (by simp at hk; omega)
    have h₂ := h 2 (by simp at hk; omega)
    have h₃ := h 3 (by simp at hk; omega)
    have h₄ := h 4 (by simp at hk; omega)
    have h₅ := h 5 (by simp at hk; omega)
    have h₆ := h 6 (by simp at hk; omega)
    have h₇ := h 7 (by simp at hk; omega)
    simp only [stencil, ↓reduceIte]
    linarith

noncomputable def smallGap : ℝ := 1 / 2764800

def shellScale : ℕ := 24000000

structure TerminalBlock (k : ℕ) where
  B : GridBlock
  Q : ℕ
  positive : 0 < Q
  eight : Bool
  length : (if eight then 8 else 5) ≤ k
  affine : ∀ x₀ x₁ x₂,
    (∀ x ∈ ({x₀,x₁,x₂} : Set ℝ), 0 ≤ x ∧ x < 1 ∧ B.Has x) →
    ModOne (x₂ - 2*x₁ + x₀) 0 →
    Int.fract ((Q : ℝ)*x₂) - 2*Int.fract ((Q : ℝ)*x₁) + Int.fract ((Q : ℝ)*x₀) = 0
  quadratic : ∀ x : ℕ → ℝ,
    (∀ j < k, 0 ≤ x j ∧ x j < 1 ∧ B.Has (x j)) →
    (∀ j, j+3 < k → ModOne (third x j) 0) →
    let z := fun j => Int.fract ((Q : ℝ)*x j)
    smallGap ≤ stencil eight (fun j => (z j)^2) ∨
      (second z 0)^2 ≤ stencil eight (fun j => (z j)^2)

noncomputable def energy {d : ℕ} (q : ℕ) (x : ℕ → Fin d → ℝ) (a : ℕ) : ℝ :=
  ∑ i, (Int.fract ((q : ℝ)*x a i))^2

lemma energy_bounds {d : ℕ} (q : ℕ) (x : ℕ → Fin d → ℝ) (a : ℕ) :
    0 ≤ energy q x a ∧ energy q x a ≤ d := by
  constructor
  · exact sum_nonneg fun _ _ => sq_nonneg _
  · calc
      _ ≤ ∑ _ : Fin d, (1 : ℝ) := sum_le_sum fun _ _ => by
        have h₀ := Int.fract_nonneg ((q : ℝ) * x a ‹Fin d›)
        have h₁ := Int.fract_lt_one ((q : ℝ) * x a ‹Fin d›)
        nlinarith
      _ = _ := by simp

lemma no_wrap {m d Q M : ℕ} {e : ℤ} (hQ : 0 < Q) (hM : 4*Q*M < m^d)
    (he : e.natAbs ≤ 4*M) (hdvd : (m : ℤ)^d ∣ (Q : ℤ)*e) : e = 0 := by
  by_contra hne
  have habs := Int.natAbs_dvd_natAbs.mpr hdvd
  rw [Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast] at habs
  have hpos := Nat.mul_pos hQ (Int.natAbs_pos.mpr hne)
  have huv := Nat.le_of_dvd hpos habs
  have hle := Nat.mul_le_mul_left Q he
  rw [show Q * (4*M) = 4*Q*M by ring] at hle
  omega

lemma affine_sq {x₀ x₁ x₂ : ℝ} (h : x₂-2*x₁+x₀ = 0) :
    x₂^2 - 2*x₁^2 + x₀^2 = 2*(x₁-x₀)^2 := by
  rw [show x₂ = 2*x₁-x₀ by linarith]
  ring

lemma second_sum {d : ℕ} (f : Fin d → ℕ → ℝ) (j : ℕ) :
    second (fun n => ∑ i, f i n) j = ∑ i, second (f i) j := by
  simp [second, sum_add_distrib, sum_sub_distrib, mul_sum]

lemma second_band (z : ℕ → ℝ) (w lo : ℝ)
    (h₀ : lo ≤ z 0 ∧ z 0 < lo+w) (h₁ : lo ≤ z 1 ∧ z 1 < lo+w)
    (h₂ : lo ≤ z 2 ∧ z 2 < lo+w) :
    second z 0 < 2*w := by
  dsimp [second]
  linarith

lemma terminal_shell_free {k M m d : ℕ} (A : TerminalBlock k)
    (hm : 0 < m) (hM : 4*A.Q*M < m^d)
    (t : Fin d → ZMod (A.B.L*m^d)) (U : Finset ℕ) (lo : ℝ)
    (hU : U ⊆ Icc 1 M)
    (hB : ∀ a ∈ U, ∀ i, A.B.Has (radix A.B.L m d t a i))
    (hs : ∀ a ∈ U, lo ≤ energy A.Q (radix A.B.L m d t) a ∧
       energy A.Q (radix A.B.L m d t) a < lo + 1 / ((shellScale : ℝ) * (m : ℝ)^2)) :
    QuadFree k U := by
  intro a ha hq
  let x (i : Fin d) (j : ℕ) := radix A.B.L m d t (a j) i
  let z (i : Fin d) (j : ℕ) := Int.fract ((A.Q : ℝ)*x i j)
  let b (j : ℕ) := (a j : ℤ)
  let E (j : ℕ) := energy A.Q (radix A.B.L m d t) (a j)
  let w : ℝ := 1 / ((shellScale : ℝ) * (m : ℝ)^2)
  have hk : 5 ≤ k := by have h := A.length; split at h <;> omega
  have hmR : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hm2 : (1 : ℝ) ≤ (m : ℝ)^2 := by nlinarith
  have hw : 8*w < smallGap ∧ 8*w < 1/(m : ℝ)^2 := by
    dsimp [w, shellScale, smallGap]
    constructor <;> field_simp <;> nlinarith
  have hwpos : 0 < w := by dsimp [w, shellScale]; positivity
  have hmod (i : Fin d) (j : ℕ) :
      ModOne (x i j) (grid A.B.L (m^d) (t i) + (b j : ℝ)/(m : ℝ)^(i.val+1)) := by
    simpa only [b, Int.cast_natCast] using radix_modOne A.B.positive hm t (a j) i
  have hbnd (j : ℕ) (hj : j < k) : (a j : ℤ) ≤ M := by
    exact_mod_cast (mem_Icc.mp (hU (ha j hj))).2
  have hΔ : (second b 0).natAbs ≤ 4*M := by
    have h₀ := hbnd 0 (by omega)
    have h₁ := hbnd 1 (by omega)
    have h₂ := hbnd 2 (by omega)
    dsimp [second, b]
    omega
  have hstep : (b 1-b 0).natAbs ≤ 4*M := by
    have h₀ := hbnd 0 (by omega)
    have h₁ := hbnd 1 (by omega)
    dsimp [b]
    omega
  have hBs (i : Fin d) (j : ℕ) (hj : j < k) : 0 ≤ x i j ∧ x i j < 1 ∧ A.B.Has (x i j) := by
    let : NeZero (A.B.L*m^d) := ⟨(Nat.mul_pos A.B.positive (pow_pos hm d)).ne'⟩
    obtain ⟨h₀, h₁⟩ := grid_mem A.B.L (m^d) (t i + (radixCoeff A.B.L m d i * a j : ℕ))
    exact ⟨h₀, h₁, hB _ (ha j hj) i⟩
  have hthird (i : Fin d) (j : ℕ) (hj : j+3 < k) : ModOne (third (x i) j) 0 := by
    have H := (modOne_second (hmod i (j+1)) (hmod i (j+1+1)) (hmod i (j+1+2))).sub
      (modOne_second (hmod i j) (hmod i (j+1)) (hmod i (j+2)))
    refine H.congr rfl ?_
    rw [← sub_div, ← Int.cast_sub]
    change (((third b j : ℤ) : ℝ)) / _ = 0
    rw [hq j hj, Int.cast_zero, zero_div]
  have est (j : ℕ) (hj : j < k) : lo ≤ E j ∧ E j < lo+w := hs _ (ha j hj)
  have hpot (i : Fin d) := A.quadratic (x i) (hBs i) (hthird i)
  let F (i : Fin d) := stencil A.eight (fun j => (z i j)^2)
  have hF (i : Fin d) : 0 ≤ F i := (hpot i).elim
    ((show 0 ≤ smallGap by norm_num [smallGap]).trans ·) ((sq_nonneg _).trans ·)
  have hsum : (∑ i : Fin d, F i) < 8*w := by
    rw [← stencil_sum]
    exact stencil_band A.eight k A.length E w lo est
  have hsmall (i : Fin d) : (second (z i) 0)^2 < 1/(m : ℝ)^2 := by
    have hi : F i < 8*w := (single_le_sum (fun j _ => hF j) (mem_univ i)).trans_lt hsum
    have hz : (second (z i) 0)^2 ≤ F i :=
      (hpot i).resolve_left (not_le_of_gt (hi.trans hw.1))
    exact hz.trans_lt (hi.trans hw.2)
  have hbzero : second b 0 = 0 := no_wrap A.positive hM hΔ <|
    radix_dvd hm (fun i => second (z i) 0) ((A.Q : ℤ)*second b 0)
      (fun i => by simpa only [Int.cast_natCast] using
        modOne_res_second (A.Q : ℤ) (hmod i 0) (hmod i 1) (hmod i 2)) hsmall
  have hzlin (i : Fin d) : second (z i) 0 = 0 := by
    apply A.affine (x i 0) (x i 1) (x i 2)
    · intro r hr
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hr
      rcases hr with rfl | rfl | rfl <;> apply hBs <;> omega
    · have h := modOne_second (hmod i 0) (hmod i 1) (hmod i 2)
      change ModOne (second (x i) 0) (((second b 0 : ℤ) : ℝ) / _) at h
      rw [hbzero, Int.cast_zero, zero_div] at h
      exact h
  have henergy : (∑ i : Fin d, 2*(z i 1-z i 0)^2) < 2*w := by
    have h := second_band E w lo (est 0 (by omega)) (est 1 (by omega)) (est 2 (by omega))
    rw [show second E 0 = ∑ i : Fin d, 2*(z i 1-z i 0)^2 from
      (second_sum (fun i j => (z i j)^2) 0).trans (sum_congr rfl fun i _ => affine_sq (hzlin i))] at h
    exact h
  have hfirst (i : Fin d) : (z i 1-z i 0)^2 < 1/(m : ℝ)^2 := by
    have h := (single_le_sum (fun j (_ : j ∈ (univ : Finset (Fin d))) =>
      mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (sq_nonneg (z j 1-z j 0))) (mem_univ i)).trans_lt henergy
    linarith [hw.2]
  have hezero : b 1 - b 0 = 0 := no_wrap A.positive hM hstep <|
    radix_dvd hm (fun i => z i 1-z i 0) ((A.Q : ℤ)*(b 1-b 0))
      (fun i => by simpa only [Int.cast_natCast] using
        modOne_difference (q := (A.Q : ℤ)) (hmod i 0) (hmod i 1)) hfirst
  dsimp [second, b] at hbzero hezero
  omega

lemma bucket_bounds (s : ℝ) (hs : 0 < s) (x : ℝ) (hx : 0 ≤ x) :
    (⌊s*x⌋₊ : ℝ)/s ≤ x ∧ x < (⌊s*x⌋₊ : ℝ)/s + 1/s := by
  constructor
  · exact (div_le_iff₀ hs).2 (by simpa only [mul_comm] using Nat.floor_le (mul_nonneg hs.le hx))
  · rw [← add_div, lt_div_iff₀ hs, mul_comm x]
    exact Nat.lt_floor_add_one _

theorem terminal_finite {k : ℕ} (A : TerminalBlock k) (M m d : ℕ)
    (hm : 0 < m) (hM : 4*A.Q*M < m^d) :
    ∃ U : Finset ℕ, U ⊆ Icc 1 M ∧ QuadFree k U ∧
      (M : ℝ)*A.B.density^d / ((shellScale : ℝ)*(m : ℝ)^2*d+1) ≤ (U.card : ℝ) := by
  let : NeZero (A.B.L*m^d) := ⟨(Nat.mul_pos A.B.positive (pow_pos hm d)).ne'⟩
  obtain ⟨T,t,hT,hcard,hB⟩ := choose_coordinates A.B (m^d) (pow_pos hm d)
    (fun i a => (radixCoeff A.B.L m d i * a : ℕ)) (Icc 1 M)
  let s : ℝ := (shellScale : ℝ)*(m : ℝ)^2
  let e := energy A.Q (radix A.B.L m d t)
  let b (a : ℕ) := ⌊s*e a⌋₊
  let K := shellScale*m^2*d+1
  have hK : (K : ℝ) = s*d+1 := by simp [K, s]
  have hs : 0 < s := by dsimp [s, shellScale]; positivity
  have hKb (a : ℕ) (_ : a ∈ T) : b a ∈ range K := by
    apply mem_range.mpr
    refine (Nat.floor_lt (mul_nonneg hs.le (energy_bounds _ _ _).1)).mpr ?_
    rw [hK]
    linarith [mul_le_mul_of_nonneg_left (energy_bounds A.Q (radix A.B.L m d t) a).2 hs.le]
  let fiber (q : ℕ) := T.filter fun a => b a = q
  have hsplit : ∑ q ∈ range K, (fiber q).card = T.card := by
    simpa only [fiber, card_eq_sum_ones] using
      (Finset.sum_fiberwise_of_maps_to hKb (fun _ => (1 : ℕ)))
  obtain ⟨q, _, hq⟩ := exists_le_of_sum_le
    (s := range K) (f := fun _ => T.card) (g := fun q => K*(fiber q).card)
    ⟨0, mem_range.mpr (by dsimp [K]; omega)⟩ (by rw [← mul_sum, hsplit]; simp)
  have hsub : fiber q ⊆ T := filter_subset _ _
  refine ⟨fiber q, hsub.trans hT, terminal_shell_free A hm hM t (fiber q) ((q : ℝ)/s)
    (hsub.trans hT) (fun a ha i => hB a (hsub ha) i) ?_, ?_⟩
  · intro a ha
    have hh : b a = q := (mem_filter.mp ha).2
    have hbb := bucket_bounds s hs (e a) (energy_bounds _ _ _).1
    change (b a : ℝ)/s ≤ e a ∧ e a < (b a : ℝ)/s + 1/s at hbb
    rw [hh] at hbb
    exact hbb
  · have hq' : (T.card : ℝ) ≤ (K : ℝ)*(fiber q).card := by exact_mod_cast hq
    have hKpos : 0 < (K : ℝ) := by rw [hK]; positivity
    change (M : ℝ)*A.B.density^d / (s*d+1) ≤ _
    rw [← hK, div_le_iff₀ hKpos, mul_comm _ (K : ℝ), mul_comm (M : ℝ)]
    apply le_trans ?_ hq'
    simpa using hcard

end Erdos142WaveThree
