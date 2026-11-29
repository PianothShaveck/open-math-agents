module

public import FormalConjecturesForMathlib.Combinatorics.AP.Basic
public import AsymptoticBounds
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.BigOperators.Ring.Finset

@[expose] public section

/-!
# A finite lower bound for Erdős 142 from the density-3/5 affine block

Averaging over grid translates keeps at least a 3/5 fraction per coordinate.
A radix grid detects every positive step smaller than half its period. A
single narrow square-sum band then excludes five-term progressions.
-/

namespace Erdos142Asymptotic

open Finset
open scoped BigOperators Classical

private noncomputable def gridPoint (M : ℕ) (z : ZMod (30 * M)) : ℝ :=
  z.val / (M : ℝ)

private lemma grid_count (M : ℕ) (hM : 0 < M) [NeZero (30 * M)] :
    ((univ : Finset (ZMod (30 * M))).filter
      (fun z => AffineBlock (gridPoint M z))).card = 18 * M := by
  classical
  let U := Ico (7 * M) (15 * M)
  let V := Ico (19 * M) (29 * M)
  have hMr : (0 : ℝ) < M := by exact_mod_cast hM
  have mem (z : ZMod (30 * M)) :
      AffineBlock (gridPoint M z) ↔ z.val ∈ U ∪ V := by
    simp only [AffineBlock, gridPoint, U, V, mem_union, mem_Ico, le_div_iff₀ hMr,
      div_lt_iff₀ hMr]
    norm_cast
  calc
    _ = (U ∪ V).card := by
      apply Finset.card_bij (fun z _ => z.val)
      · intro z hz
        exact (mem z).mp (mem_filter.mp hz).2
      · intro a _ b _ h
        simpa only [ZMod.natCast_zmod_val] using congrArg (fun n : ℕ => (n : ZMod (30 * M))) h
      · intro n hn
        have hlt : n < 30 * M := by
          simp only [U, V, mem_union, mem_Ico] at hn
          rcases hn with ⟨_, h⟩ | ⟨_, h⟩ <;> omega
        have hv := ZMod.val_natCast_of_lt hlt
        exact ⟨(n : ZMod (30 * M)), mem_filter.mpr ⟨mem_univ _, (mem _).mpr (by rwa [hv])⟩, hv⟩
    _ = 18 * M := by
      rw [Finset.card_union_of_disjoint, Nat.card_Ico, Nat.card_Ico]
      · omega
      · apply Finset.disjoint_left.mpr
        simp only [U, V, mem_Ico]
        omega

private lemma choose_shift (M : ℕ) (hM : 0 < M) [NeZero (30 * M)]
    (f : ℕ → ZMod (30 * M)) (S : Finset ℕ) :
    ∃ t : ZMod (30 * M), 3 * S.card ≤
      5 * (S.filter fun a => AffineBlock (gridPoint M (t + f a))).card := by
  classical
  let keep (t : ZMod (30 * M)) (a : ℕ) :=
    if AffineBlock (gridPoint M (t + f a)) then (1 : ℕ) else 0
  have row (t : ZMod (30 * M)) :
      (∑ a ∈ S, keep t a) = (S.filter fun a => AffineBlock (gridPoint M (t + f a))).card := by
    simp [keep]
  have col (a : ℕ) : ∑ t, keep t a = 18 * M := by
    rw [← grid_count M hM]
    let indicator (z : ZMod (30 * M)) := if AffineBlock (gridPoint M z) then (1 : ℕ) else 0
    calc
      ∑ t, keep t a = ∑ t, indicator t :=
        Equiv.sum_comp (Equiv.addRight (f a)) indicator
      _ = _ := by simp [indicator]
  have hsum : ∑ t, (S.filter fun a => AffineBlock (gridPoint M (t + f a))).card =
      S.card * (18 * M) := by
    simp only [← row]
    rw [Finset.sum_comm]
    simp [col]
  obtain ⟨t, _, ht⟩ := Finset.exists_le_of_sum_le
    (s := (univ : Finset (ZMod (30 * M)))) (f := fun _ => 3 * S.card)
    (g := fun t => 5 * (S.filter fun a => AffineBlock (gridPoint M (t + f a))).card)
    ⟨0, mem_univ _⟩ (by
      rw [show (∑ _ : ZMod (30 * M), 3 * S.card) = (30 * M) * (3 * S.card) by simp [ZMod.card]]
      rw [← Finset.mul_sum, hsum]
      apply le_of_eq
      ring)
  exact ⟨t, ht⟩

private lemma choose_coordinates (M : ℕ) (hM : 0 < M) [NeZero (30 * M)]
    {d : ℕ} (f : Fin d → ℕ → ZMod (30 * M)) (S : Finset ℕ) :
    ∃ (T : Finset ℕ) (t : Fin d → ZMod (30 * M)),
      T ⊆ S ∧ 3 ^ d * S.card ≤ 5 ^ d * T.card ∧
      ∀ a ∈ T, ∀ i, AffineBlock (gridPoint M (t i + f i a)) := by
  classical
  induction d generalizing S with
  | zero => exact ⟨S, Fin.elim0, Subset.rfl, by simp, fun _ _ i => i.elim0⟩
  | succ d ih =>
    obtain ⟨t₀, ht₀⟩ := choose_shift M hM (f 0) S
    let S₀ := S.filter fun a => AffineBlock (gridPoint M (t₀ + f 0 a))
    obtain ⟨T, t, hsub, hcard, hall⟩ := ih (fun i => f i.succ) S₀
    refine ⟨T, Fin.cases t₀ t, hsub.trans (filter_subset _ _), ?_, ?_⟩
    · calc
        3 ^ (d + 1) * S.card = 3 ^ d * (3 * S.card) := by rw [pow_succ]; ac_rfl
        _ ≤ 3 ^ d * (5 * S₀.card) := Nat.mul_le_mul_left _ ht₀
        _ = 5 * (3 ^ d * S₀.card) := by ac_rfl
        _ ≤ 5 * (5 ^ d * T.card) := Nat.mul_le_mul_left _ hcard
        _ = 5 ^ (d + 1) * T.card := by rw [pow_succ]; ac_rfl
    · intro a ha i
      refine Fin.cases ?_ (fun j => ?_) i
      · exact (mem_filter.mp (hsub ha)).2
      · exact hall a ha j

private lemma grid_step (M w : ℕ) (hM : 0 < M) (t : ZMod (30 * M)) (a e : ℕ) :
    ModStep (30 * (w : ℝ) * e / M)
      (gridPoint M (t + (30 * w * a : ℕ))) (gridPoint M (t + (30 * w * (a + e) : ℕ))) := by
  let : NeZero (30 * M) := ⟨by omega⟩
  let v (n : ℕ) := t.val + 30 * w * n
  have val (n : ℕ) : (t + (30 * w * n : ℕ) : ZMod (30 * M)).val = v n % (30 * M) := by
    rw [← ZMod.natCast_zmod_val t, ← Nat.cast_add, ZMod.val_natCast]
  have split (n : ℕ) : gridPoint M (t + (30 * w * n : ℕ)) =
      (v n : ℝ) / M - 30 * ((v n / (30 * M) : ℕ) : ℝ) := by
    rw [gridPoint, val]
    have h := congrArg (fun (n : ℕ) => (n : ℝ)) (Nat.mod_add_div (v n) (30 * M))
    push_cast at h
    have hMr : (M : ℝ) ≠ 0 := by positivity
    field_simp
    linarith
  refine ⟨((v a / (30 * M) : ℕ) : ℤ) - ((v (a + e) / (30 * M) : ℕ) : ℤ), ?_⟩
  rw [split, split]
  simp only [Int.cast_sub, Int.cast_natCast]
  have he : (v (a + e) : ℝ) = v a + 30 * (w : ℝ) * e := by unfold v; push_cast; ring
  rw [he]
  ring

private lemma residue_bounds {x : ℝ} (h : AffineBlock x) :
    0 ≤ affineResidue x ∧ affineResidue x < 15 := by
  rw [affineResidue_eq_fract h]
  constructor
  · positivity
  · linarith [Int.fract_lt_one (x / 15)]

private lemma residue_sub (x y : ℝ) {s : ℝ} (h : ModStep s x y) :
    ∃ n : ℤ, affineResidue y - affineResidue x = s + 15 * (n : ℝ) := by
  obtain ⟨n, hn⟩ := h
  unfold affineResidue
  split <;> split
  · exact ⟨2 * n, by push_cast; linarith⟩
  · exact ⟨2 * n + 1, by push_cast; linarith⟩
  · exact ⟨2 * n - 1, by push_cast; linarith⟩
  · exact ⟨2 * n, by push_cast; linarith⟩

private noncomputable def radix (m d : ℕ) (t : Fin d → ZMod (30 * m ^ d))
    (a : ℕ) (i : Fin d) : ℝ :=
  gridPoint (m ^ d) (t i + (30 * m ^ (d - 1 - i.val) * a : ℕ))

private lemma radix_step {m d : ℕ} (hm : 0 < m) (t : Fin d → ZMod (30 * m ^ d))
    (a e : ℕ) (i : Fin d) :
    ModStep (30 * (e : ℝ) / (m : ℝ) ^ (i.val + 1)) (radix m d t a i) (radix m d t (a + e) i) := by
  have hp : (m : ℝ) ^ d = (m : ℝ) ^ (d - 1 - i.val) * (m : ℝ) ^ (i.val + 1) := by
    rw [← pow_add, show d - 1 - i.val + (i.val + 1) = d by omega]
  have he : 30 * ((m ^ (d - 1 - i.val) : ℕ) : ℝ) * e / ((m ^ d : ℕ) : ℝ) =
      30 * (e : ℝ) / (m : ℝ) ^ (i.val + 1) := by
    push_cast
    rw [hp]
    have hmr : (0 : ℝ) < m := by exact_mod_cast hm
    field_simp
  rw [← he]
  exact grid_step _ _ (pow_pos hm d) _ _ _

private lemma step_divisible {m i e : ℕ} (hm : 0 < m) (hdvd : m ^ i ∣ 2 * e)
    {v : ℝ} (z : ℤ) (hv : v = 30 * (e : ℝ) / (m : ℝ) ^ (i + 1) + 15 * (z : ℝ))
    (hsmall : v ^ 2 < 1 / (m : ℝ) ^ 2) : m ^ (i + 1) ∣ 2 * e := by
  obtain ⟨b, hb⟩ := hdvd
  have hmr : (0 : ℝ) < m := by exact_mod_cast hm
  have hb' : 2 * (e : ℝ) = (m : ℝ) ^ i * b := by exact_mod_cast hb
  have heq : v * (m : ℝ) = 15 * ((b : ℝ) + m * (z : ℝ)) := by
    rw [hv, pow_succ]
    field_simp
    nlinarith only [hb']
  have hsq : (v * (m : ℝ)) ^ 2 < 1 := by
    rw [mul_pow]
    exact (lt_div_iff₀ (by positivity : 0 < (m : ℝ) ^ 2)).mp hsmall
  have hlo : -1 < v * (m : ℝ) := by nlinarith [sq_nonneg (v * (m : ℝ) + 1)]
  have hhi : v * (m : ℝ) < 1 := by nlinarith [sq_nonneg (v * (m : ℝ) - 1)]
  have hzlo : (-1 : ℝ) < (((b : ℤ) + (m : ℤ) * z : ℤ) : ℝ) := by push_cast; linarith
  have hzhi : (((b : ℤ) + (m : ℤ) * z : ℤ) : ℝ) < 1 := by push_cast; linarith
  have hzlo' : (-1 : ℤ) < (b : ℤ) + (m : ℤ) * z := by exact_mod_cast hzlo
  have hzhi' : (b : ℤ) + (m : ℤ) * z < 1 := by exact_mod_cast hzhi
  have hz : (b : ℤ) = (m : ℤ) * (-z) := by rw [mul_neg]; omega
  have hd' : (m : ℤ) ∣ (b : ℤ) := ⟨-z, hz⟩
  have hd : m ∣ b := by exact_mod_cast hd'
  obtain ⟨c, hc⟩ := hd
  exact ⟨c, by rw [hb, hc, pow_succ]; ac_rfl⟩

private noncomputable def energy {m d : ℕ} (t : Fin d → ZMod (30 * m ^ d)) (a : ℕ) : ℝ :=
  ∑ i, (affineResidue (radix m d t a i)) ^ 2

private lemma band_free {m d N : ℕ} (hm : 0 < m) (hN : 2 * N ≤ m ^ d)
    (t : Fin d → ZMod (30 * m ^ d)) (T : Finset ℕ) (q : ℕ)
    (hT : T ⊆ Icc 1 N) (hB : ∀ a ∈ T, ∀ i, AffineBlock (radix m d t a i))
    (hE : ∀ a ∈ T, ⌊(m : ℝ) ^ 2 * energy t a⌋₊ = q) :
    (T : Set ℕ).IsAPOfLengthFree 5 := by
  intro A hA hAP
  obtain ⟨a, e, hcard, hAP⟩ := hAP
  have ha (j : ℕ) (hj : j < 5) : a + j * e ∈ T := by
    apply hA
    rw [hAP]
    exact ⟨j, by exact_mod_cast hj, by simp⟩
  have he : 0 < e := by
    by_contra! hn
    have he : e = 0 := by omega
    have hsing : A = {a} := by
      rw [hAP, he]
      ext x
      constructor
      · rintro ⟨j, _, rfl⟩
        simp
      · intro hx
        exact ⟨0, by decide, by simpa using hx.symm⟩
    rw [hsing] at hcard
    simp at hcard
  have hlt : 2 * e < m ^ d := by
    have h0 := (mem_Icc.mp (hT (ha 0 (by decide)))).1
    have h4 := (mem_Icc.mp (hT (ha 4 (by decide)))).2
    omega
  let g (i : Fin d) (j : ℕ) := radix m d t (a + j * e) i
  have hs (i : Fin d) (j : ℕ) :
      ModStep (30 * (e : ℝ) / (m : ℝ) ^ (i.val + 1)) (g i j) (g i (j + 1)) := by
    have h := radix_step hm t (a + j * e) e i
    simpa only [g, Nat.add_mul, Nat.one_mul, ← Nat.add_assoc] using h
  have hpot (i : Fin d) : AffineConclusion (g i 0) (g i 1) (g i 2) (g i 3) (g i 4) :=
    affine_five_potential (hB _ (ha 0 (by decide)) i) (hB _ (ha 1 (by decide)) i)
      (hB _ (ha 2 (by decide)) i) (hB _ (ha 3 (by decide)) i) (hB _ (ha 4 (by decide)) i)
      (hs i 0) (hs i 1) (hs i 2) (hs i 3)
  let gap (i : Fin d) := fiveGap (g i 0) (g i 2) (g i 4)
  have hpos (i : Fin d) : 0 ≤ gap i := by
    rcases hpot i with h | ⟨v, _, hv⟩
    · exact (by norm_num : (0 : ℝ) ≤ 31).trans h
    · change fiveGap _ _ _ ≥ 0
      rw [hv]
      positivity
  have hsum : ∑ i, gap i = energy t (a + 0 * e) + energy t (a + 4 * e) -
      2 * energy t (a + 2 * e) := by simp [gap, g, fiveGap, energy, sum_sub_distrib, sum_add_distrib, mul_sum]
  have hm₂ : (0 : ℝ) < (m : ℝ) ^ 2 := by positivity
  have hm₁ : (1 : ℝ) ≤ (m : ℝ) ^ 2 := by
    have h : (1 : ℝ) ≤ m := by exact_mod_cast hm
    nlinarith
  have band (j : ℕ) (hj : j < 5) :
      (q : ℝ) ≤ (m : ℝ) ^ 2 * energy t (a + j * e) ∧
        (m : ℝ) ^ 2 * energy t (a + j * e) < (q : ℝ) + 1 := by
    have hn : 0 ≤ (m : ℝ) ^ 2 * energy t (a + j * e) := by exact mul_nonneg (sq_nonneg _) (sum_nonneg fun _ _ => sq_nonneg _)
    have h := hE _ (ha j hj)
    exact ⟨h ▸ Nat.floor_le hn, h ▸ Nat.lt_floor_add_one _⟩
  have hsmall (i : Fin d) : gap i < 2 / (m : ℝ) ^ 2 := by
    apply (lt_div_iff₀ hm₂).mpr
    have hl := Finset.single_le_sum (f := gap) (fun j _ => hpos j) (mem_univ i)
    have hli := mul_le_mul_of_nonneg_left hl hm₂.le
    rw [hsum] at hli
    linarith [(band 0 (by decide)).2, (band 2 (by decide)).1, (band 4 (by decide)).2]
  have hdiv (i : ℕ) (hi : i ≤ d) : m ^ i ∣ 2 * e := by
    induction i with
    | zero => simp
    | succ i ih =>
      let j : Fin d := ⟨i, by omega⟩
      have hgap := (lt_div_iff₀ hm₂).mp (hsmall j)
      rcases hpot j with h | ⟨v, hv, hg⟩
      · change 31 ≤ gap j at h
        have := mul_le_mul_of_nonneg_right h hm₂.le
        nlinarith
      · change gap j = _ at hg
        rw [hg] at hgap
        obtain ⟨z, hz⟩ := residue_sub (g j 0) (g j 1) (hs j 0)
        exact step_divisible hm (ih (by omega)) z (hv.1 ▸ hz)
          ((lt_div_iff₀ hm₂).mpr (by linarith))
  exact False.elim ((not_le_of_gt hlt) (Nat.le_of_dvd (by omega) (hdiv d le_rfl)))

/-- A finite lower bound with the exact block density in each coordinate. -/
theorem affine_r_five_finite (N m d : ℕ) (hm : 0 < m) (hd : 0 < d)
    (hN : 2 * N ≤ m ^ d) :
    (N : ℝ) * (3 / 5 : ℝ) ^ d / (225 * d * (m : ℝ) ^ 2) ≤ (Set.IsAPOfLengthFree.maxCard 5 N : ℝ) := by
  classical
  let : NeZero (30 * m ^ d) := ⟨by have h := pow_pos hm d; omega⟩
  obtain ⟨T, t, hT, hcard, hB⟩ := choose_coordinates (m ^ d) (pow_pos hm d)
    (fun i a => ((30 * m ^ (d - 1 - i.val) * a : ℕ) : ZMod (30 * m ^ d))) (Icc 1 N)
  let bucket (a : ℕ) := ⌊(m : ℝ) ^ 2 * energy t a⌋₊
  let K := 225 * d * m ^ 2
  have hK : 0 < K := by dsimp [K]; positivity
  have hbucket (a : ℕ) (ha : a ∈ T) : bucket a ∈ range K := by
    have henergy : energy t a < 225 * (d : ℝ) := by
      unfold energy
      have hf (i : Fin d) : affineResidue (radix m d t a i) ^ 2 < 225 := by
        obtain ⟨hl, hu⟩ := residue_bounds (hB a ha i)
        change 0 ≤ affineResidue (radix m d t a i) at hl
        change affineResidue (radix m d t a i) < 15 at hu
        nlinarith
      calc
        _ < ∑ _ : Fin d, (225 : ℝ) := Finset.sum_lt_sum_of_nonempty
          ⟨⟨0, hd⟩, mem_univ _⟩ (fun i _ => hf i)
        _ = _ := by simp [mul_comm]
    apply mem_range.mpr
    apply (Nat.floor_lt (by exact mul_nonneg (sq_nonneg _) (sum_nonneg fun _ _ => sq_nonneg _))).mpr
    dsimp [K]
    push_cast
    have hp : 0 < (m : ℝ) ^ 2 := by positivity
    nlinarith
  let fiber (q : ℕ) := T.filter (fun a => bucket a = q)
  have hsplit : ∑ q ∈ range K, (fiber q).card = T.card := by
    simpa only [fiber, card_eq_sum_ones] using
      (Finset.sum_fiberwise_of_maps_to hbucket (fun _ => (1 : ℕ)))
  obtain ⟨q, _, hqcard⟩ := Finset.exists_le_of_sum_le
    (s := range K) (f := fun _ => T.card) (g := fun q => K * (fiber q).card)
    ⟨0, mem_range.mpr hK⟩ (by rw [← Finset.mul_sum, hsplit]; simp)
  let U := fiber q
  have hUT : U ⊆ T := filter_subset _ _
  have hUS : U ⊆ Icc 1 N := hUT.trans hT
  have hfree : (U : Set ℕ).IsAPOfLengthFree 5 := band_free hm hN t U q hUS
    (fun a ha i => hB a (hUT ha) i) (fun a ha => (mem_filter.mp ha).2)
  have hUr : U.card ≤ Set.IsAPOfLengthFree.maxCard 5 N := by
    apply le_csSup
    · refine ⟨N, ?_⟩
      rintro _ ⟨S, hS, _, rfl⟩
      simpa using Finset.card_le_card hS
    · exact ⟨U, hUS, hfree, rfl⟩
  have hcard' : (3 : ℝ) ^ d * N ≤ (5 : ℝ) ^ d * T.card := by
    have h : 3 ^ d * N ≤ 5 ^ d * T.card := by simpa using hcard
    exact_mod_cast h
  have hfiber : (T.card : ℝ) ≤ (K : ℝ) * U.card := by exact_mod_cast hqcard
  have hU : (U.card : ℝ) ≤ (Set.IsAPOfLengthFree.maxCard 5 N : ℝ) := by exact_mod_cast hUr
  have hKr : (K : ℝ) = 225 * d * (m : ℝ) ^ 2 := by unfold K; push_cast; rfl
  rw [← hKr, div_le_iff₀ (by positivity), div_pow, ← mul_div_assoc, div_le_iff₀ (by positivity)]
  calc
    (N : ℝ) * 3 ^ d ≤ 5 ^ d * T.card := by linarith
    _ ≤ 5 ^ d * ((K : ℝ) * U.card) := mul_le_mul_of_nonneg_left hfiber (by positivity)
    _ ≤ 5 ^ d * ((K : ℝ) * (Set.IsAPOfLengthFree.maxCard 5 N : ℝ)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hU (by positivity)) (by positivity)
    _ = (Set.IsAPOfLengthFree.maxCard 5 N : ℝ) * K * 5 ^ d := by ring

end Erdos142Asymptotic

#print axioms Erdos142Asymptotic.affine_r_five_finite
