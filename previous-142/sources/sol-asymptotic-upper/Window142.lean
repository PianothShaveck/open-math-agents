module

public import OMAReductions.R_Erdos142_erdos_142_variants_lower_R3

@[expose] public section

/-!
# An upper bound for reciprocal mass on the R3 windows

Each piece translates to an interval of length `4 ^ j`. Its reciprocal
mass is bounded by its extremal cardinality divided by `4 * 4 ^ j`.
The normalized extremal cardinality is antitone in `j`.
-/

namespace Erdos142

open Asymptotics Filter Finset
open OMA.R_Erdos142_erdos_142_variants_lower_R3

theorem reciprocal_window_bound {k n : ℕ} (hk : 1 < k) {S : Finset ℕ}
    (hwindow : ∀ x ∈ S, ∃ j ∈ Ico n (2 * n), 4 * 4 ^ j < x ∧ x ≤ 5 * 4 ^ j)
    (hfree : (S : Set ℕ).IsAPOfLengthFree k) :
    (∑ x ∈ S, (x : ℝ)⁻¹) ≤ (n : ℝ) * ((r k (4 ^ n) : ℝ) / (4 : ℝ) ^ n) / 4 := by
  let B (j : ℕ) := S.filter (fun x ↦ 4 * 4 ^ j < x ∧ x ≤ 5 * 4 ^ j)
  let U (j : ℕ) := (Icc 1 (4 ^ j)).filter (fun x ↦ 4 * 4 ^ j + x ∈ S)
  have hUfree (j : ℕ) : (U j : Set ℕ).IsAPOfLengthFree k := by
    rw [apFree_iff hk] at hfree ⊢
    rintro ⟨a, d, hd, h⟩
    refine hfree ⟨4 * 4 ^ j + a, d, hd, fun i hi ↦ ?_⟩
    simpa only [Nat.add_assoc, Finset.mem_coe] using (mem_filter.mp (h i hi)).2
  have hcard (j : ℕ) : (B j).card ≤ r k (4 ^ j) := by
    apply le_trans _ (card_le_r (filter_subset _ _) (hUfree j))
    apply card_le_card_of_injOn (fun x ↦ x - 4 * 4 ^ j)
    · intro x hx
      obtain ⟨hxS, hleft, hright⟩ := mem_filter.mp hx
      apply mem_filter.mpr
      refine ⟨mem_Icc.mpr ⟨?_, ?_⟩, ?_⟩
      · change 1 ≤ x - 4 * 4 ^ j
        omega
      · change x - 4 * 4 ^ j ≤ 4 ^ j
        omega
      · change 4 * 4 ^ j + (x - 4 * 4 ^ j) ∈ S
        rwa [show 4 * 4 ^ j + (x - 4 * 4 ^ j) = x by omega]
    · intro x hx y hy heq
      have hx' := (mem_filter.mp hx).2.1
      have hy' := (mem_filter.mp hy).2.1
      change x - 4 * 4 ^ j = y - 4 * 4 ^ j at heq
      omega
  have hpart : (Ico n (2 * n)).biUnion B = S := by
    ext x
    simp only [mem_biUnion]
    constructor
    · rintro ⟨j, _, hx⟩
      exact (mem_filter.mp hx).1
    · intro hx
      obtain ⟨j, hj, hleft, hright⟩ := hwindow x hx
      exact ⟨j, hj, mem_filter.mpr ⟨hx, hleft, hright⟩⟩
  have hdisj : (↑(Ico n (2 * n)) : Set ℕ).PairwiseDisjoint B := by
    intro j _ l _ hjl
    refine disjoint_left.mpr fun x hx hy ↦ hjl ?_
    have hx' := (mem_filter.mp hx).2
    have hy' := (mem_filter.mp hy).2
    exact le_antisymm (blockIndex_le le_rfl hx'.1 hy'.2) (blockIndex_le le_rfl hy'.1 hx'.2)
  have hblock (j : ℕ) (hj : j ∈ Ico n (2 * n)) :
      (∑ x ∈ B j, (x : ℝ)⁻¹) ≤ ((r k (4 ^ n) : ℝ) / (4 : ℝ) ^ n) / 4 := by
    calc
      _ ≤ ∑ _x ∈ B j, ((4 : ℝ) * 4 ^ j)⁻¹ := by
        apply sum_le_sum
        intro x hx
        have hleft := (mem_filter.mp hx).2.1
        exact inv_anti₀ (by positivity) (by exact_mod_cast hleft.le)
      _ = ((B j).card : ℝ) / (4 * (4 : ℝ) ^ j) := by simp [div_eq_mul_inv]
      _ ≤ (r k (4 ^ j) : ℝ) / (4 * (4 : ℝ) ^ j) :=
        div_le_div_of_nonneg_right (by exact_mod_cast hcard j) (by positivity)
      _ = ((r k (4 ^ j) : ℝ) / (4 : ℝ) ^ j) / 4 := by ring
      _ ≤ _ := div_le_div_of_nonneg_right
        (blockDensity_antitone hk (mem_Ico.mp hj).1) (by norm_num)
  rw [← hpart, sum_biUnion hdisj]
  calc
    _ ≤ ∑ _j ∈ Ico n (2 * n), ((r k (4 ^ n) : ℝ) / (4 : ℝ) ^ n) / 4 := sum_le_sum hblock
    _ = _ := by simp [Nat.card_Ico, show 2 * n - n = n by omega, mul_div_assoc]

theorem reciprocal_window_iff_littleO {k : ℕ} (hk : 3 ≤ k) :
    (∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ S : Finset ℕ,
      (∀ x ∈ S, ∃ j ∈ Ico n (2 * n), 4 * 4 ^ j < x ∧ x ≤ 5 * 4 ^ j) →
      (¬ ∃ a d : ℕ, 0 < d ∧ ∀ i < k, a + i * d ∈ S) →
      (∑ x ∈ S, (x : ℝ)⁻¹) ≤ ε) ↔
    (fun N ↦ (r k N : ℝ)) =o[atTop] (fun N : ℕ ↦ (N : ℝ) / Real.log N) := by
  have hk' : 1 < k := by omega
  constructor
  · intro h
    apply littleO_of_window hk
    intro ε hε
    filter_upwards [h ε hε] with n hn S hS hfree
    exact hn S hS ((apFree_iff hk').mp hfree)
  · intro h ε hε
    have hlog4 : 0 < Real.log 4 := Real.log_pos (by norm_num)
    have hpow : Tendsto (fun n : ℕ ↦ (4 : ℕ) ^ n) atTop atTop :=
      tendsto_pow_atTop_atTop_of_one_lt (by decide)
    have hcoef : 0 < 4 * Real.log 4 * ε := by positivity
    filter_upwards [hpow.eventually (h.def hcoef), eventually_gt_atTop (0 : ℕ)]
      with n hn hn0 S hS hfree
    have hnlog : 0 < (n : ℝ) * Real.log 4 := by positivity
    have hpowpos : 0 < (4 : ℝ) ^ n := by positivity
    have hmul : (r k (4 ^ n) : ℝ) * ((n : ℝ) * Real.log 4) ≤
        4 * Real.log 4 * ε * (4 : ℝ) ^ n := by
      have hn' : (r k (4 ^ n) : ℝ) ≤
          (4 * Real.log 4 * ε) * ((4 : ℝ) ^ n / ((n : ℝ) * Real.log 4)) := by
        simpa only [Function.comp_apply, Real.norm_of_nonneg (Nat.cast_nonneg _),
          Nat.cast_pow, Nat.cast_ofNat, Real.log_pow,
          Real.norm_of_nonneg (div_nonneg hpowpos.le hnlog.le)] using hn
      rwa [← mul_div_assoc, le_div_iff₀ hnlog] at hn'
    apply (reciprocal_window_bound hk' hS ((apFree_iff hk').mpr hfree)).trans
    rw [div_le_iff₀ (by norm_num : (0 : ℝ) < 4), ← mul_div_assoc, div_le_iff₀ hpowpos]
    apply (mul_le_mul_iff_right₀ hlog4).mp
    calc
      _ = (r k (4 ^ n) : ℝ) * ((n : ℝ) * Real.log 4) := by ring
      _ ≤ 4 * Real.log 4 * ε * (4 : ℝ) ^ n := hmul
      _ = _ := by ring

theorem r3_h2_iff_long_littleO :
    OMA.R_Erdos142_erdos_142_variants_lower_R3.H2 ↔
      ∀ k : ℕ, 4 ≤ k →
        (fun N ↦ (r k N : ℝ)) =o[atTop] (fun N : ℕ ↦ (N : ℝ) / Real.log N) := by
  constructor
  · intro h k hk
    exact (reciprocal_window_iff_littleO (by omega)).mp (h k hk)
  · intro h k hk
    exact (reciprocal_window_iff_littleO (by omega)).mpr (h k hk)

end Erdos142

#print axioms Erdos142.reciprocal_window_bound
#print axioms Erdos142.reciprocal_window_iff_littleO
#print axioms Erdos142.r3_h2_iff_long_littleO
