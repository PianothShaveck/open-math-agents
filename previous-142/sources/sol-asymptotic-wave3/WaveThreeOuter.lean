module

public import WaveThreeTerminal

@[expose] public section

namespace Erdos142WaveThree

open Finset
open scoped BigOperators Classical

structure AffineStage (k : ℕ) where
  B : GridBlock
  length : 5 ≤ k
  potential : ∀ x : ℕ → ℝ,
    (∀ j < k, 0 ≤ x j ∧ x j < 1 ∧ B.Has (x j)) →
    (∀ j, j+1 < k → ModOne (x (j+1) - x j) (x 1 - x 0)) →
    ∀ j, j+4 < k →
    let z := fun j => Int.fract (2*x j)
    let gap := (z j)^2 + (z (j+4))^2 - 2*(z (j+2))^2
    1 / 10 ≤ gap ∨ (0 ≤ gap ∧ ∀ l < 3, second z (j+l) = 0)

lemma third_squared_of_affine (z : ℕ → ℝ) (j : ℕ)
    (h₀ : second z j = 0) (h₁ : second z (j+1) = 0) :
    third (fun n => (z n)^2) j = 0 := by
  unfold third
  unfold second at h₀ h₁ ⊢
  dsimp only
  rw [show z (j+1+2) = 2*z (j+1+1)-z (j+1) by linarith]
  rw [show j+1+1=j+2 by omega, show z (j+2) = 2*z (j+1)-z j by linarith]
  ring

lemma third_sum {d : ℕ} (f : Fin d → ℕ → ℝ) (j : ℕ) :
    third (fun n => ∑ i, f i n) j = ∑ i, third (f i) j := by
  simp [third, second_sum, sum_sub_distrib]

lemma affine_labels {k : ℕ} (b : ℕ → ℕ)
    (h : ∀ j, j+3 < k → third (fun n => (b n : ℤ)) j = 0)
    (h₁ : b 1 = b 0) (h₂ : b 2 = b 0) : ∀ j < k, b j = b 0 := by
  intro j
  induction j using Nat.strong_induction_on with
  | h n ih =>
    intro hn
    by_cases hn' : 3 ≤ n
    · let j := n-3
      have hₐ := ih j (by dsimp [j]; omega) (by dsimp [j]; omega)
      have hᵦ := ih (j+1) (by dsimp [j]; omega) (by dsimp [j]; omega)
      have h𝒸 := ih (j+2) (by dsimp [j]; omega) (by dsimp [j]; omega)
      have hD := h j (by dsimp [j]; omega)
      simp only [third, second, show j+1+2=n by dsimp [j]; omega,
        show j+1+1=j+2 by omega, hₐ, hᵦ, h𝒸] at hD
      omega
    · obtain rfl | rfl | rfl : n = 0 ∨ n = 1 ∨ n = 2 := by omega
      · rfl
      · exact h₁
      · exact h₂

lemma outer_shell_free {k N m d : ℕ} (A : AffineStage k) (hm : 0 < m)
    (hN : 2*N ≤ m^d) (t : Fin d → ZMod (A.B.L*m^d))
    (U V : Finset ℕ) (hU : U ⊆ Icc 1 (m^2)) (hquad : QuadFree k U)
    (hV : V ⊆ Icc 1 N)
    (hB : ∀ a ∈ V, ∀ i, A.B.Has (radix A.B.L m d t a i))
    (q : ℕ) (hband : ∀ a ∈ V, ∃ b ∈ U,
      q + 16*b = ⌊(1600*(m : ℝ)^2)*energy 2 (radix A.B.L m d t) a⌋₊ + 16*m^2) :
    (V : Set ℕ).IsAPOfLengthFree k := by
  intro W hWV hW
  exfalso
  obtain ⟨c,e,hAP⟩ := hW
  have hk := A.length
  let a (j : ℕ) := c+j*e
  have ha (j : ℕ) (hj : j < k) : a j ∈ V := hWV (by
    rw [hAP.eq]
    exact ⟨j, by exact_mod_cast hj, by simp [a]⟩)
  have he : 0 < e := by
    by_contra hn
    have hzero : e=0 := by omega
    have hh : W = {c} := by
      rw [hAP.eq, hzero]
      ext n
      simp only [nsmul_zero, add_zero, Set.mem_ofPred_eq, Set.mem_singleton_iff]
      exact ⟨fun ⟨_,_,h⟩ => h.symm, fun h => ⟨0, by exact_mod_cast (show 0 < k from by
        have := A.length; omega), h.symm⟩⟩
    have hcard := hAP.card
    rw [hh] at hcard
    simp at hcard
    have hlen : (1 : ℕ∞) < (k : ℕ∞) := by exact_mod_cast (show 1 < k by omega)
    exact (ne_of_lt hlen) hcard
  have heN : e < N := by
    have h₀ := mem_Icc.mp (hV (ha 0 (by have := A.length; omega)))
    have h₁ := mem_Icc.mp (hV (ha 1 (by have := A.length; omega)))
    dsimp [a] at h₀ h₁
    omega
  let x (i : Fin d) (j : ℕ) := radix A.B.L m d t (a j) i
  let z (i : Fin d) (j : ℕ) := Int.fract (2*x i j)
  let E (j : ℕ) := energy 2 (radix A.B.L m d t) (a j)
  let s : ℝ := 1600*(m : ℝ)^2
  have hs : 0 < s := by
    have : (0 : ℝ) < m := by exact_mod_cast hm
    dsimp [s]
    positivity
  have hsmin : (1600 : ℝ) ≤ s := by
    have : (1 : ℝ) ≤ m := by exact_mod_cast hm
    dsimp [s]
    nlinarith
  let bkt (j : ℕ) := ⌊s*E j⌋₊
  let b (j : ℕ) := (bkt j+16*m^2-q)/16
  have hlabel (j : ℕ) (hj : j < k) : b j ∈ U ∧ q+16*b j = bkt j+16*m^2 := by
    obtain ⟨l, hl, hq⟩ := hband _ (ha j hj)
    change q+16*l=bkt j+16*m^2 at hq
    have hh : b j = l := by dsimp [b]; rw [← hq]; omega
    simpa only [hh] using And.intro hl hq
  have hLb (j : ℕ) (hj : j < k) : (b j : ℝ) ≤ (m : ℝ)^2 := by
    exact_mod_cast (mem_Icc.mp (hU (hlabel j hj).1)).2
  let base : ℝ := (q - (16 : ℝ)*(m : ℝ)^2)/s
  have hbin (j : ℕ) (hj : j < k) :
      base+(16 : ℝ)*(b j : ℝ)/s ≤ E j ∧ E j < base+(16 : ℝ)*(b j : ℝ)/s+1/s := by
    have heq : (q : ℝ)+16*(b j : ℝ) = (bkt j : ℝ)+16*(m : ℝ)^2 := by
      exact_mod_cast (hlabel j hj).2
    have hb : base+16*(b j : ℝ)/s = (bkt j : ℝ)/s := by
      dsimp [base]
      field_simp
      linarith
    rw [hb]
    exact bucket_bounds s hs (E j) (energy_bounds _ _ _).1
  have hwindow (j : ℕ) (hj : j < k) : base ≤ E j ∧ E j < base+1/50 := by
    obtain ⟨hlo,hhi⟩ := hbin j hj
    have hlow : base ≤ base+16*(b j : ℝ)/s := le_add_of_nonneg_right (by positivity)
    have hu : (16*(b j : ℝ) + 1) / s < 1/50 := by
      apply (div_lt_iff₀ hs).2
      have hm2 : (1 : ℝ) ≤ (m : ℝ)^2 := by dsimp [s] at hsmin; linarith
      dsimp [s]
      linarith [hLb j hj]
    constructor
    · exact hlow.trans hlo
    · linarith [show 16*(b j : ℝ)/s+1/s = (16*(b j : ℝ)+1)/s by ring]
  have hx (i : Fin d) (j : ℕ) (hj : j < k) : 0 ≤ x i j ∧ x i j < 1 ∧ A.B.Has (x i j) := by
    let : NeZero (A.B.L*m^d) := ⟨(Nat.mul_pos A.B.positive (pow_pos hm d)).ne'⟩
    exact ⟨(grid_mem _ _ _).1, (grid_mem _ _ _).2, hB _ (ha j hj) i⟩
  have hmod (i : Fin d) (j : ℕ) :=
    radix_modOne A.B.positive hm t (a j) i
  have hstep (i : Fin d) (j : ℕ) :
      ModOne (x i (j+1) - x i j) ((e : ℝ)/(m : ℝ)^(i.val+1)) := by
    refine ((hmod i (j+1)).sub (hmod i j)).congr rfl ?_
    simp only [a, Nat.cast_add, Nat.cast_mul]
    ring
  have hsteps (i : Fin d) (j : ℕ) (_ : j+1 < k) :
      ModOne (x i (j+1)-x i j) (x i 1-x i 0) := by
    obtain ⟨n, hn⟩ := hstep i j
    obtain ⟨r, hr⟩ := hstep i 0
    exact ⟨n-r, by push_cast; linarith⟩
  have lift (j : ℕ) (hj : j+4 < k) (i : Fin d) :
      ∀ l < 3, second (z i) (j+l) = 0 := by
    let F (i : Fin d) := (z i j)^2 + (z i (j+4))^2 - 2*(z i (j+2))^2
    have hpot (i : Fin d) : 1/10 ≤ F i ∨ (0 ≤ F i ∧ ∀ l < 3, second (z i) (j+l) = 0) :=
      A.potential (x i) (hx i) (hsteps i) j hj
    have hpos (i : Fin d) : 0 ≤ F i := (hpot i).elim (fun h => by linarith) And.left
    have hsum : (∑ i, F i) < 1/10 := by
      have h₀ := hwindow j (by omega)
      have h₂ := hwindow (j+2) (by omega)
      have h₄ := hwindow (j+4) hj
      have heq : (∑ i, F i) = E j+E (j+4)-2*E (j+2) := by
        simp [F, E, z, x, energy, sum_add_distrib, sum_sub_distrib, mul_sum]
      rw [heq]
      linarith
    exact ((hpot i).resolve_left (not_le_of_gt <|
      (single_le_sum (fun i _ => hpos i) (mem_univ i)).trans_lt hsum)).2
  have D₂ (i : Fin d) (j : ℕ) (hj : j+2 < k) : second (z i) j = 0 := by
    let w := min j (k-5)
    have h₀ : w ≤ j := Nat.min_le_left _ _
    have h₁ : w ≤ k-5 := Nat.min_le_right _ _
    have h₂ : j-w < 3 := by
      dsimp [w]
      omega
    simpa only [Nat.add_sub_of_le h₀] using lift w (by have := A.length; omega) i (j-w) h₂
  have D₃ (j : ℕ) (hj : j+3 < k) : third E j = 0 := by
    change third (fun n => ∑ i : Fin d, (z i n)^2) j = 0
    rw [third_sum]
    exact sum_eq_zero fun i _ => third_squared_of_affine (z i) j (D₂ i j (by omega))
      (D₂ i (j+1) (by omega))
  have D₃b (j : ℕ) (hj : j+3 < k) : third (fun n => (b n : ℤ)) j = 0 := by
    have h₀ := hbin j (by omega)
    have h₁ := hbin (j+1) (by omega)
    have h₂ := hbin (j+2) (by omega)
    have h₃ := hbin (j+3) hj
    let Z := third (fun n => (b n : ℤ)) j
    have hE := D₃ j hj
    simp only [third, second, show j+1+1=j+2 by omega, show j+1+2=j+3 by omega] at hE
    have hZ : (16/s)*(Z : ℝ) =
        (16*(b (j+3) : ℝ)/s - 3*(16*(b (j+2) : ℝ)/s) +
          3*(16*(b (j+1) : ℝ)/s) - 16*(b j : ℝ)/s) := by
      simp only [Z, third, second, Int.cast_sub, Int.cast_add, Int.cast_mul,
        Int.cast_ofNat, Int.cast_natCast]
      rw [show j+1+1=j+2 by omega, show j+1+2=j+3 by omega]
      ring
    have hscale : 0 < (16 : ℝ)/s := by positivity
    have hupper : (Z : ℝ) < 1 := by
      apply (mul_lt_mul_iff_right₀ hscale).mp
      rw [hZ, mul_one]
      have hp : (0 : ℝ) < 1/s := by positivity
      ring_nf at h₀ h₁ h₂ h₃ hE hp ⊢
      linarith only [hE, h₀.2, h₁.1, h₂.2, h₃.1, hp]
    have hlower : (-1 : ℝ) < (Z : ℝ) := by
      apply (mul_lt_mul_iff_right₀ hscale).mp
      rw [hZ, mul_neg_one]
      have hp : (0 : ℝ) < 1/s := by positivity
      ring_nf at h₀ h₁ h₂ h₃ hE hp ⊢
      linarith only [hE, h₀.1, h₁.2, h₂.1, h₃.2, hp]
    have hu : Z < 1 := by exact_mod_cast hupper
    have hl : -1 < Z := by exact_mod_cast hlower
    change Z = 0
    omega
  obtain ⟨hb₁,hb₂⟩ := hquad b (fun j hj => (hlabel j hj).1) D₃b
  have hsame (j : ℕ) (hj : j < k) : b j = b 0 := affine_labels b D₃b hb₁ hb₂ j hj
  let lo := base+16*(b 0 : ℝ)/s
  have hthin (j : ℕ) (hj : j < k) : lo ≤ E j ∧ E j < lo+1/s := by
    simpa only [hsame j hj] using hbin j hj
  have henergy : (∑ i : Fin d, 2*(z i 1-z i 0)^2) < 2*(1/s) := by
    have h := second_band E (1/s) lo (hthin 0 (by omega)) (hthin 1 (by omega)) (hthin 2 (by omega))
    rw [show second E 0 = ∑ i : Fin d, 2*(z i 1-z i 0)^2 from
      (second_sum (fun i j => (z i j)^2) 0).trans (sum_congr rfl fun i _ => affine_sq (D₂ i 0 (by omega)))] at h
    exact h
  have hsmall (i : Fin d) : (z i 1-z i 0)^2 < 1/(m : ℝ)^2 := by
    have h := (single_le_sum (fun j (_ : j ∈ (univ : Finset (Fin d))) =>
      mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (sq_nonneg (z j 1-z j 0))) (mem_univ i)).trans_lt henergy
    have hh : 1/s ≤ 1/(m : ℝ)^2 := by
      apply one_div_le_one_div_of_le (by positivity)
      dsimp [s]
      linarith [sq_nonneg (m : ℝ)]
    linarith
  have hcong (i : Fin d) : ModOne (z i 1-z i 0) (((2*(e : ℤ) : ℤ) : ℝ)/(m : ℝ)^(i.val+1)) := by
    have h := modOne_difference (q := 2) (a := (a 0 : ℤ)) (b := (a 1 : ℤ))
      (by simpa only [Int.cast_natCast] using hmod i 0)
      (by simpa only [Int.cast_natCast] using hmod i 1)
    refine h.congr ?_ ?_
    · norm_num [z, x]
    · simp [a]
  have hdvd := Int.natAbs_dvd_natAbs.mpr
    (radix_dvd hm (fun i => z i 1-z i 0) (2*(e : ℤ)) hcong hsmall)
  rw [Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_natCast] at hdvd
  change m^d ∣ 2*e at hdvd
  have hle := Nat.le_of_dvd (show 0 < 2*e by omega) hdvd
  omega

lemma translate_buckets {T U : Finset ℕ} {M K : ℕ} (bkt : ℕ → ℕ)
    (hU : U ⊆ Icc 1 M) (hT : ∀ a ∈ T, bkt a+16*M < K) (hK : 0 < K) :
    ∃ q : ℕ, U.card*T.card ≤ K*(T.filter fun a => ∃ b ∈ U, q+16*b=bkt a+16*M).card := by
  classical
  let shift (a b : ℕ) := bkt a+16*M-16*b
  let fiber (q : ℕ) := T.filter fun a => ∃ b ∈ U, q+16*b=bkt a+16*M
  let keep (q a : ℕ) := if ∃ b ∈ U, q+16*b=bkt a+16*M then (1 : ℕ) else 0
  have row (q : ℕ) : ∑ a ∈ T, keep q a = (fiber q).card := by simp [keep, fiber]
  have col (a : ℕ) (ha : a ∈ T) : ∑ q ∈ range K, keep q a = U.card := by
    let J := U.image (shift a)
    have hj (q : ℕ) : q ∈ J ↔ ∃ b ∈ U, q+16*b=bkt a+16*M := by
      simp only [J, mem_image]
      constructor <;> rintro ⟨b,hb,hq⟩ <;> refine ⟨b,hb,?_⟩
      · have hh := (mem_Icc.mp (hU hb)).2
        dsimp [shift] at hq
        omega
      · dsimp [shift]
        omega
    have hJ : J ⊆ range K := by
      intro q hq
      obtain ⟨b,hb,rfl⟩ := mem_image.mp hq
      exact mem_range.mpr ((Nat.sub_le _ _).trans_lt (hT a ha))
    have hcard : J.card = U.card := by
      apply card_image_of_injOn
      intro b hb c hc heq
      have h₁ := (mem_Icc.mp (hU hb)).2
      have h₂ := (mem_Icc.mp (hU hc)).2
      dsimp [shift] at heq
      omega
    have heq : (range K).filter (· ∈ J) = J := by
      ext q
      exact ⟨fun h => (mem_filter.mp h).2, fun h => mem_filter.mpr ⟨hJ h,h⟩⟩
    rw [← hcard]
    simp only [keep, ← hj, sum_boole, heq, Nat.cast_id]
  have hsum : ∑ q ∈ range K, (fiber q).card = U.card*T.card := by
    simp only [← row]
    rw [sum_comm]
    calc
      _ = ∑ a ∈ T, U.card := sum_congr rfl col
      _ = _ := by simp [mul_comm]
  obtain ⟨q,_,hq⟩ := exists_le_of_sum_le (s := range K)
    (f := fun _ => U.card*T.card) (g := fun q => K*(fiber q).card)
    ⟨0,mem_range.mpr hK⟩ (by
      calc
        _ = K*(U.card*T.card) := by simp
        _ ≤ _ := by rw [← hsum, mul_sum])
  exact ⟨q,hq⟩

lemma le_maxCard {k N : ℕ} (V : Finset ℕ) (hV : V ⊆ Icc 1 N)
    (hfree : (V : Set ℕ).IsAPOfLengthFree k) : V.card ≤ Set.IsAPOfLengthFree.maxCard k N := by
  apply le_csSup
  · refine ⟨N, ?_⟩
    rintro _ ⟨S, hS, _, rfl⟩
    simpa using Finset.card_le_card hS
  · exact ⟨V,hV,hfree,rfl⟩

theorem outer_finite {k : ℕ} (A : AffineStage k) (N m d : ℕ)
    (hm : 0 < m) (hN : 2*N ≤ m^d) (U : Finset ℕ)
    (hU : U ⊆ Icc 1 (m^2)) (hquad : QuadFree k U) :
    (N : ℝ)*A.B.density^d*U.card / (1600*(m : ℝ)^2*d+16*(m : ℝ)^2+1) ≤
      (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  classical
  let : NeZero (A.B.L*m^d) := ⟨(Nat.mul_pos A.B.positive (pow_pos hm d)).ne'⟩
  obtain ⟨T,t,hT,hcard,hB⟩ := choose_coordinates A.B (m^d) (pow_pos hm d)
    (fun i a => (radixCoeff A.B.L m d i * a : ℕ)) (Icc 1 N)
  let s : ℝ := 1600*(m : ℝ)^2
  let E := energy 2 (radix A.B.L m d t)
  let bkt (a : ℕ) := ⌊s*E a⌋₊
  let K := 1600*m^2*d+16*m^2+1
  have hK : (K : ℝ) = s*d+16*(m : ℝ)^2+1 := by simp [K, s]
  have hs : 0 ≤ s := by dsimp [s]; positivity
  have hlim (a : ℕ) (_ : a ∈ T) : bkt a+16*m^2 < K := by
    have hfloor := Nat.floor_le (mul_nonneg hs (energy_bounds 2 (radix A.B.L m d t) a).1)
    have hu := mul_le_mul_of_nonneg_left (energy_bounds 2 (radix A.B.L m d t) a).2 hs
    have hn : (bkt a : ℝ) ≤ s*d := hfloor.trans hu
    have : (bkt a : ℝ)+16*(m : ℝ)^2 < (K : ℝ) := by rw [hK]; linarith
    exact_mod_cast this
  obtain ⟨q,hq⟩ := translate_buckets bkt hU hlim (by dsimp [K]; omega)
  let V := T.filter fun a => ∃ b ∈ U, q+16*b=bkt a+16*m^2
  have hVT : V ⊆ T := filter_subset _ _
  have hfree := outer_shell_free A hm hN t U V hU hquad (hVT.trans hT)
    (fun a ha i => hB a (hVT ha) i) q (fun a ha => (mem_filter.mp ha).2)
  have hV : (V.card : ℝ) ≤ (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
    exact_mod_cast le_maxCard V (hVT.trans hT) hfree
  have hKpos : 0 < (K : ℝ) := by rw [hK]; positivity
  change (N : ℝ)*A.B.density^d*U.card / (s*d+16*(m : ℝ)^2+1) ≤ _
  rw [← hK, div_le_iff₀ hKpos, mul_comm _ (K : ℝ), mul_comm _ (U.card : ℝ), mul_comm (N : ℝ)]
  calc
    _ ≤ (U.card : ℝ)*T.card := mul_le_mul_of_nonneg_left (by simpa using hcard) (by positivity)
    _ ≤ (K : ℝ)*V.card := by exact_mod_cast hq
    _ ≤ _ := mul_le_mul_of_nonneg_left hV hKpos.le

theorem two_stage_finite {k : ℕ} (A : AffineStage k) (B : TerminalBlock k)
    (N m₁ d₁ m₂ d₂ : ℕ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂)
    (h₁ : 2*N ≤ m₁^d₁) (h₂ : 4*B.Q*m₁^2 < m₂^d₂) :
    (N : ℝ)*A.B.density^d₁*B.B.density^d₂ /
      ((1600*(d₁ : ℝ)+17)*((shellScale : ℝ)*(m₂ : ℝ)^2*d₂+1)) ≤
      (Set.IsAPOfLengthFree.maxCard k N : ℝ) := by
  obtain ⟨U,hU,hfree,hUcard⟩ := terminal_finite B (m₁^2) m₂ d₂ hm₂ h₂
  have h := outer_finite A N m₁ d₁ hm₁ h₁ U hU hfree
  have hm : (1 : ℝ) ≤ m₁ := by exact_mod_cast hm₁
  have hm₂' : (1 : ℝ) ≤ m₂ := by exact_mod_cast hm₂
  have hm₁sq : (1 : ℝ) ≤ (m₁ : ℝ)^2 := by nlinarith
  have hr : 0 ≤ (N : ℝ)*A.B.density^d₁ := by unfold GridBlock.density; positivity
  have ht : 0 ≤ B.B.density^d₂ := by unfold GridBlock.density; positivity
  have h₀ : 0 < (1600*(m₁ : ℝ)^2*d₁+16*(m₁ : ℝ)^2+1) := by positivity
  have hden : 1600*(m₁ : ℝ)^2*d₁+16*(m₁ : ℝ)^2+1 ≤ (1600*(d₁ : ℝ)+17)*(m₁ : ℝ)^2 := by
    linarith [show (1600*(d₁ : ℝ)+17)*(m₁ : ℝ)^2 =
      1600*(m₁ : ℝ)^2*d₁+17*(m₁ : ℝ)^2 by ring]
  push_cast at hUcard
  calc
    _ = (N : ℝ)*A.B.density^d₁*
        ((m₁ : ℝ)^2*B.B.density^d₂/((shellScale : ℝ)*(m₂ : ℝ)^2*d₂+1)) /
        ((1600*(d₁ : ℝ)+17)*(m₁ : ℝ)^2) := by
      field_simp
    _ ≤ (N : ℝ)*A.B.density^d₁*U.card / (1600*(m₁ : ℝ)^2*d₁+16*(m₁ : ℝ)^2+1) := by
      exact div_le_div₀ (mul_nonneg hr (by positivity))
        (mul_le_mul_of_nonneg_left hUcard hr) h₀ hden
    _ ≤ _ := h

end Erdos142WaveThree
