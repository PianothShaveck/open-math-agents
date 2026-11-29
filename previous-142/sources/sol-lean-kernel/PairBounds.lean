module

public import APCnf
import NoZeroCertificate
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.Push
import Mathlib.Tactic.Tauto

@[expose] public section

/-! Sharp bounds for 5-AP-free sets on `[1, 117]` meeting every reflection pair.
The CNF encoding and the combinatorial reductions are adapted from the local
Gemini `SatCertificates.lean`. -/

namespace Erdos142Kernel

open Finset Std.Sat
def cnfN0_0_Bge2 : CNF Nat :=
  let aps := ap5Clauses 117
  let pairClauses := (List.range 58).flatMap fun idx =>
    let r := idx + 1
    let u := 59 - r - 1
    let v := 59 + r - 1
    let b := 117 + idx
    [ [(u, true), (v, true)],
      [(b, false), (u, true)],
      [(b, false), (v, true)],
      [(u, false), (v, false), (b, true)] ]
  let p0 := 175
  let b0 := 117
  let pClauses :=
    [ [(p0, false), (b0, true)], [(b0, false), (p0, true)] ] ++
    (List.range 57).flatMap fun k =>
      let i := k + 1
      let pi := 175 + i
      let pim1 := 175 + k
      let bi := 117 + i
      [ [(pi, false), (pim1, true), (bi, true)],
        [(pim1, false), (pi, true)],
        [(bi, false), (pi, true)] ]
  let q1 := 233
  let qClauses :=
    [ [(q1, false), (b0, true)],
      [(q1, false), (b0 + 1, true)],
      [(b0, false), (b0 + 1, false), (q1, true)] ] ++
    (List.range 56).flatMap fun k =>
      let i := k + 2
      let qi := 232 + i
      let qim1 := 232 + (i - 1)
      let pim1 := 175 + (i - 1)
      let bi := 117 + i
      [ [(qi, false), (qim1, true), (pim1, true)],
        [(qi, false), (qim1, true), (bi, true)],
        [(qim1, false), (qi, true)],
        [(pim1, false), (bi, false), (qi, true)] ] ++
    [ [(232 + 57, true)] ]
  { clauses := (aps ++ pairClauses ++ pClauses ++ qClauses).toArray }

theorem cnfN0_0_Bge2_unsat : cnfN0_0_Bge2.Unsat := by
  apply NoZeroCertificate.unsat _ (by decide +kernel)
  unfold Rup.inputsMatch
  decide +kernel

def symPairs (S : Finset ℕ) : Finset ℕ :=
  (Icc 1 58).filter fun r => 59 - r ∈ S ∧ 59 + r ∈ S

def symPrefixCount (S : Finset ℕ) (k : ℕ) : ℕ :=
  ((Icc 1 (k + 1)).filter fun r => 59 - r ∈ S ∧ 59 + r ∈ S).card

private theorem symPrefixCount_zero (S : Finset ℕ) :
    symPrefixCount S 0 = if 58 ∈ S ∧ 60 ∈ S then 1 else 0 := by
  unfold symPrefixCount
  have h1 : Icc 1 1 = {1} := by decide +kernel
  rw [h1]
  by_cases h : 58 ∈ S ∧ 60 ∈ S
  · have hEq : ({1} : Finset ℕ).filter (fun r => 59 - r ∈ S ∧ 59 + r ∈ S) = {1} := by
      ext x; simp only [mem_filter, mem_singleton]; constructor
      · exact fun hx => hx.1
      · rintro rfl; exact ⟨rfl, h⟩
    rw [hEq]; simp [h]
  · have hEq : ({1} : Finset ℕ).filter (fun r => 59 - r ∈ S ∧ 59 + r ∈ S) = ∅ := by
      ext x; simp only [mem_filter, mem_singleton, notMem_empty, iff_false, not_and]
      rintro rfl h58 h60; exact h ⟨h58, h60⟩
    rw [hEq]; simp [h]

private theorem symPrefixCount_succ (S : Finset ℕ) (k : ℕ) :
    symPrefixCount S (k + 1) =
      symPrefixCount S k + if 59 - (k + 2) ∈ S ∧ 59 + (k + 2) ∈ S then 1 else 0 := by
  unfold symPrefixCount
  have hIcc : Icc 1 (k + 2) = insert (k + 2) (Icc 1 (k + 1)) := by
    ext x; simp only [mem_Icc, mem_insert]; omega
  have hnot : k + 2 ∉ Icc 1 (k + 1) := by simp only [mem_Icc]; omega
  rw [hIcc, filter_insert]
  by_cases h : 59 - (k + 2) ∈ S ∧ 59 + (k + 2) ∈ S
  · simp only [h, and_self, ↓reduceIte]
    rw [card_insert_of_notMem (fun hm => hnot (mem_filter.mp hm).1)]
  · simp only [h, ↓reduceIte, add_zero]

/-- Unconditional SAT+LRAT proof: if `S ⊆ [1, 117]` is 5-AP-free and covers every
    reflection pair `{59 - r, 59 + r}` (`N₀(S) = 0`), then at most 1 pair has both points in `S`. -/
theorem no_sym_zero_pairs_pairs_le_1 (S : Finset ℕ) (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (cover : ∀ r ∈ Icc 1 58, 59 - r ∈ S ∨ 59 + r ∈ S) :
    (symPairs S).card ≤ 1 := by
  by_contra hgt
  push Not at hgt
  let env : Nat → Bool := fun v =>
    if v < 117 then decide (v + 1 ∈ S)
    else if v < 175 then
      let r := v - 117 + 1
      decide (59 - r ∈ S ∧ 59 + r ∈ S)
    else if v < 233 then
      decide (1 ≤ symPrefixCount S (v - 175))
    else
      decide (2 ≤ symPrefixCount S (v - 232))
  have hall : cnfN0_0_Bge2.eval env = true := by
    simp only [cnfN0_0_Bge2, CNF.eval, Array.all_eq_true_iff_forall_mem, List.mem_toArray,
      List.mem_append]
    intro c hc
    rcases hc with ((hc | hc) | hc) | hc
    · apply ap5Clauses_eval_true 117 S free env _ c hc
      intro i hi; simp [env, hi]
    · simp only [List.mem_flatMap, List.mem_range] at hc
      rcases hc with ⟨idx, hidx, hmem⟩
      have hcov := cover (idx + 1) (mem_Icc.mpr ⟨by omega, by omega⟩)
      have hu : env (59 - (idx + 1) - 1) = decide (59 - (idx + 1) ∈ S) := by
        simp only [env, show 59 - (idx + 1) - 1 < 117 by omega, ↓reduceIte]
        have : 59 - (idx + 1) - 1 + 1 = 59 - (idx + 1) := by omega
        rw [this]
      have hv : env (59 + (idx + 1) - 1) = decide (59 + (idx + 1) ∈ S) := by
        simp only [env, show 59 + (idx + 1) - 1 < 117 by omega, ↓reduceIte]
        have : 59 + (idx + 1) - 1 + 1 = 59 + (idx + 1) := by omega
        rw [this]
      have hb : env (117 + idx) = decide (59 - (idx + 1) ∈ S ∧ 59 + (idx + 1) ∈ S) := by
        simp only [env, show ¬(117 + idx < 117) by omega, show 117 + idx < 175 by omega,
          ↓reduceIte, show 117 + idx - 117 + 1 = idx + 1 by omega]
      simp only [List.mem_cons, List.mem_nil_iff, or_false] at hmem
      rcases hmem with rfl | rfl | rfl | rfl
      · simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hu, hv, beq_true,
          Bool.or_eq_true, decide_eq_true_eq]
        exact hcov
      · simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hb, hu, beq_false,
          beq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not, decide_eq_true_eq]
        tauto
      · simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hb, hv, beq_false,
          beq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not, decide_eq_true_eq]
        tauto
      · simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hb, hu, hv, beq_false,
          beq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not, decide_eq_true_eq]
        tauto
    · simp only [List.mem_cons, List.mem_nil_iff, or_false,
        List.mem_flatMap, List.mem_range] at hc
      rcases hc with (rfl | rfl) | ⟨k, hk, hmem⟩
      · have hp0 : env 175 = decide (1 ≤ symPrefixCount S 0) := by simp [env]
        have hb0 : env 117 = decide (58 ∈ S ∧ 60 ∈ S) := by simp [env]
        rw [symPrefixCount_zero] at hp0
        simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hp0, hb0]
        by_cases h : 58 ∈ S ∧ 60 ∈ S <;> simp [h]
      · have hp0 : env 175 = decide (1 ≤ symPrefixCount S 0) := by simp [env]
        have hb0 : env 117 = decide (58 ∈ S ∧ 60 ∈ S) := by simp [env]
        rw [symPrefixCount_zero] at hp0
        simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hp0, hb0]
        by_cases h : 58 ∈ S ∧ 60 ∈ S <;> simp [h]
      · have hpi : env (175 + (k + 1)) = decide (1 ≤ symPrefixCount S (k + 1)) := by
          simp only [env, show ¬(175 + (k + 1) < 117) by omega,
            show ¬(175 + (k + 1) < 175) by omega, show 175 + (k + 1) < 233 by omega,
            ↓reduceIte, show 175 + (k + 1) - 175 = k + 1 by omega]
        have hpim1 : env (175 + k) = decide (1 ≤ symPrefixCount S k) := by
          simp only [env, show ¬(175 + k < 117) by omega,
            show ¬(175 + k < 175) by omega, show 175 + k < 233 by omega,
            ↓reduceIte, show 175 + k - 175 = k by omega]
        have hbi : env (117 + (k + 1)) = decide (59 - (k + 2) ∈ S ∧ 59 + (k + 2) ∈ S) := by
          simp only [env, show ¬(117 + (k + 1) < 117) by omega,
            show 117 + (k + 1) < 175 by omega, ↓reduceIte,
            show 117 + (k + 1) - 117 + 1 = k + 2 by omega]
        have hstep := symPrefixCount_succ S k
        rcases hmem with rfl | rfl | rfl <;>
        · simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hpi, hpim1, hbi,
            beq_false, beq_true, Bool.or_eq_true, Bool.not_eq_true',
            decide_eq_false_iff_not, decide_eq_true_eq]
          by_cases h : 59 - (k + 2) ∈ S ∧ 59 + (k + 2) ∈ S <;> simp_all <;> omega
    · simp only [List.mem_append, List.mem_cons, List.mem_nil_iff, or_false,
        List.mem_flatMap, List.mem_range] at hc
      rcases hc with (rfl | rfl | rfl) | ⟨k, hk, hmem | hunit⟩
      · have hq1 : env 233 = decide (2 ≤ symPrefixCount S 1) := by simp [env]
        have hb0 : env 117 = decide (58 ∈ S ∧ 60 ∈ S) := by simp [env]
        have hstep := symPrefixCount_succ S 0
        rw [symPrefixCount_zero] at hstep
        simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hq1, hb0,
          beq_false, beq_true, Bool.or_eq_true, Bool.not_eq_true',
          decide_eq_false_iff_not, decide_eq_true_eq]
        by_cases h1 : 58 ∈ S ∧ 60 ∈ S <;> by_cases h2 : 57 ∈ S ∧ 61 ∈ S <;> simp_all
      · have hq1 : env 233 = decide (2 ≤ symPrefixCount S 1) := by simp [env]
        have hb1 : env 118 = decide (57 ∈ S ∧ 61 ∈ S) := by simp [env]
        have hstep := symPrefixCount_succ S 0
        rw [symPrefixCount_zero] at hstep
        simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hq1, hb1,
          beq_false, beq_true, Bool.or_eq_true, Bool.not_eq_true',
          decide_eq_false_iff_not, decide_eq_true_eq]
        by_cases h1 : 58 ∈ S ∧ 60 ∈ S <;> by_cases h2 : 57 ∈ S ∧ 61 ∈ S <;> simp_all
      · have hq1 : env 233 = decide (2 ≤ symPrefixCount S 1) := by simp [env]
        have hb0 : env 117 = decide (58 ∈ S ∧ 60 ∈ S) := by simp [env]
        have hb1 : env 118 = decide (57 ∈ S ∧ 61 ∈ S) := by simp [env]
        have hstep := symPrefixCount_succ S 0
        rw [symPrefixCount_zero] at hstep
        simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hq1, hb0, hb1,
          beq_false, beq_true, Bool.or_eq_true, Bool.not_eq_true',
          decide_eq_false_iff_not, decide_eq_true_eq]
        by_cases h1 : 58 ∈ S ∧ 60 ∈ S <;> by_cases h2 : 57 ∈ S ∧ 61 ∈ S <;> simp_all
      · have hqi : env (232 + (k + 2)) = decide (2 ≤ symPrefixCount S (k + 2)) := by
          simp only [env, show ¬(232 + (k + 2) < 117) by omega,
            show ¬(232 + (k + 2) < 175) by omega, show ¬(232 + (k + 2) < 233) by omega,
            ↓reduceIte, show 232 + (k + 2) - 232 = k + 2 by omega]
        have hqim1 : env (232 + (k + 2 - 1)) = decide (2 ≤ symPrefixCount S (k + 1)) := by
          simp only [env, show ¬(232 + (k + 2 - 1) < 117) by omega,
            show ¬(232 + (k + 2 - 1) < 175) by omega, show ¬(232 + (k + 2 - 1) < 233) by omega,
            ↓reduceIte, show 232 + (k + 2 - 1) - 232 = k + 1 by omega]
        have hpim1 : env (175 + (k + 2 - 1)) = decide (1 ≤ symPrefixCount S (k + 1)) := by
          simp only [env, show ¬(175 + (k + 2 - 1) < 117) by omega,
            show ¬(175 + (k + 2 - 1) < 175) by omega, show 175 + (k + 2 - 1) < 233 by omega,
            ↓reduceIte, show 175 + (k + 2 - 1) - 175 = k + 1 by omega]
        have hbi : env (117 + (k + 2)) = decide (59 - (k + 3) ∈ S ∧ 59 + (k + 3) ∈ S) := by
          simp only [env, show ¬(117 + (k + 2) < 117) by omega,
            show 117 + (k + 2) < 175 by omega, ↓reduceIte,
            show 117 + (k + 2) - 117 + 1 = k + 3 by omega]
        have hstep : symPrefixCount S (k + 2) =
            symPrefixCount S (k + 1) + if 59 - (k + 3) ∈ S ∧ 59 + (k + 3) ∈ S then 1 else 0 :=
          symPrefixCount_succ S (k + 1)
        rcases hmem with rfl | rfl | rfl | rfl <;>
        · simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hqi, hqim1, hpim1, hbi,
            beq_false, beq_true, Bool.or_eq_true, Bool.not_eq_true',
            decide_eq_false_iff_not, decide_eq_true_eq]
          by_cases h : 59 - (k + 3) ∈ S ∧ 59 + (k + 3) ∈ S
          · rw [if_pos h] at hstep; simp_all <;> omega
          · rw [if_neg h] at hstep; simp_all <;> omega
      · subst hunit
        have hq57 : env (232 + 57) = decide (2 ≤ (symPairs S).card) := by
          simp only [env, show ¬(232 + 57 < 117) by omega, show ¬(232 + 57 < 175) by omega,
            show ¬(232 + 57 < 233) by omega, ↓reduceIte, show 232 + 57 - 232 = 57 by omega,
            symPrefixCount, symPairs]
          rfl
        simp only [CNF.Clause.eval_cons, CNF.Clause.eval_nil, Bool.or_false, hq57, beq_true,
          decide_eq_true_eq]
        omega
  exact Bool.noConfusion (hall.symm.trans (cnfN0_0_Bge2_unsat env))

/-- Exact pair decomposition identity:
    `S.card = (if 59 ∈ S then 1 else 0) + 2 * B(S) + Z(S)`. -/
def asymPairs (S : Finset ℕ) : Finset ℕ :=
  (Icc 1 58).filter fun r => (59 - r ∈ S) ≠ (59 + r ∈ S)

theorem card_decomp_117 (S : Finset ℕ) (inc : S ⊆ Icc 1 117) :
    S.card = (if 59 ∈ S then 1 else 0) + 2 * (symPairs S).card + (asymPairs S).card := by
  have hsum : S.card = ∑ x ∈ Icc 1 117, if x ∈ S then 1 else 0 := by
    rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_one]
    congr 1
    ext x; simp only [mem_filter]; exact ⟨fun hx => ⟨inc hx, hx⟩, fun h => h.2⟩
  have hsplit : ∑ x ∈ Icc 1 117, (if x ∈ S then 1 else 0) =
      (if 59 ∈ S then 1 else 0) +
      ∑ r ∈ Icc 1 58, ((if 59 - r ∈ S then 1 else 0) + (if 59 + r ∈ S then 1 else 0)) := by
    rw [Finset.sum_add_distrib]
    have hL : ∑ r ∈ Icc 1 58, (if 59 - r ∈ S then 1 else 0) =
        ∑ x ∈ Icc 1 58, (if x ∈ S then 1 else 0) := by
      apply Finset.sum_bij (fun r _ => 59 - r)
      · intro r hr; simp only [mem_Icc] at hr ⊢; omega
      · intro r₁ hr₁ r₂ hr₂ h; simp only [mem_Icc] at hr₁ hr₂; omega
      · intro x hx; simp only [mem_Icc] at hx; exact ⟨59 - x, mem_Icc.mpr ⟨by omega, by omega⟩, by omega⟩
      · intro _ _; rfl
    have hR : ∑ r ∈ Icc 1 58, (if 59 + r ∈ S then 1 else 0) =
        ∑ x ∈ Icc 60 117, (if x ∈ S then 1 else 0) := by
      apply Finset.sum_bij (fun r _ => 59 + r)
      · intro r hr; simp only [mem_Icc] at hr ⊢; omega
      · intro r₁ hr₁ r₂ hr₂ h; simp only [mem_Icc] at hr₁ hr₂; omega
      · intro x hx; simp only [mem_Icc] at hx; exact ⟨x - 59, mem_Icc.mpr ⟨by omega, by omega⟩, by omega⟩
      · intro _ _; rfl
    rw [hL, hR]
    have hU1 : Icc 1 117 = insert 59 (Icc 1 58 ∪ Icc 60 117) := by
      ext x; simp only [mem_Icc, mem_insert, mem_union]; omega
    have hnot59 : 59 ∉ Icc 1 58 ∪ Icc 60 117 := by simp only [mem_union, mem_Icc]; omega
    have hdisj : Disjoint (Icc 1 58) (Icc 60 117) := by
      rw [Finset.disjoint_left]; intro x hx; simp only [mem_Icc] at hx ⊢; omega
    rw [hU1, Finset.sum_insert hnot59, Finset.sum_union hdisj]
  have hpair : ∑ r ∈ Icc 1 58, ((if 59 - r ∈ S then 1 else 0) + (if 59 + r ∈ S then 1 else 0)) =
      2 * (symPairs S).card + (asymPairs S).card := by
    have hB : 2 * (symPairs S).card = ∑ r ∈ Icc 1 58, if (59 - r ∈ S ∧ 59 + r ∈ S) then 2 else 0 := by
      rw [← Finset.sum_filter, symPairs, Finset.sum_const, smul_eq_mul, mul_comm]
    have hZ : (asymPairs S).card = ∑ r ∈ Icc 1 58, if ((59 - r ∈ S) ≠ (59 + r ∈ S)) then 1 else 0 := by
      rw [← Finset.sum_filter, Finset.sum_const, smul_eq_mul, mul_one]
      rfl
    rw [hB, hZ, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro r _
    by_cases hu : 59 - r ∈ S <;> by_cases hv : 59 + r ∈ S <;> simp [hu, hv]
  omega

/-- Corollary: any 5-AP-free `S ⊆ [1, 117]` with `N₀(S) = 0` has `|S| ≤ 60` (sharp!). -/
theorem no_sym_zero_pairs_card_le_60 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (cover : ∀ r ∈ Icc 1 58, 59 - r ∈ S ∨ 59 + r ∈ S) : S.card ≤ 60 := by
  have hB := no_sym_zero_pairs_pairs_le_1 S free cover
  have hdecomp := card_decomp_117 S inc
  have hBZ : (symPairs S).card + (asymPairs S).card ≤ 58 := by
    have hdisj : Disjoint (symPairs S) (asymPairs S) := by
      rw [Finset.disjoint_left]
      intro r hr1 hr2
      simp only [symPairs, asymPairs, mem_filter] at hr1 hr2
      exact hr2.2 (by simp [hr1.2.1, hr1.2.2])
    have hsub : symPairs S ∪ asymPairs S ⊆ Icc 1 58 :=
      Finset.union_subset (filter_subset _ _) (filter_subset _ _)
    rw [← Finset.card_union_of_disjoint hdisj]
    exact (card_le_card hsub).trans (by decide +kernel)
  by_cases hm : 59 ∈ S <;> simp [hm] at hdecomp <;> omega

/-- Corollary: every 5-AP-free `S ⊆ [1, 117]` of size `≥ 69` has at least one
    reflection-symmetric missing pair (`N₀(S) ≥ 1`). -/
theorem exists_sym_zero_pair_of_card_69 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (hcard : 69 ≤ S.card) :
    ∃ r ∈ Icc 1 58, 59 - r ∉ S ∧ 59 + r ∉ S := by
  by_contra h
  push Not at h
  have hcov : ∀ r ∈ Icc 1 58, 59 - r ∈ S ∨ 59 + r ∈ S := by
    intro r hr
    by_cases hu : 59 - r ∈ S
    · exact Or.inl hu
    · exact Or.inr (h r hr hu)
  have hle := no_sym_zero_pairs_card_le_60 S inc free hcov
  omega

/-- Bitmask of the verified sharp witness for `N₀(S) = 0`: `|S| = 60`, `B(S) = 1`, `59 ∈ S`. -/
def maskN0_60 : ℕ :=
  (List.foldl (fun acc x => acc ||| (1 <<< x)) 0
    [3, 8, 9, 10, 12, 14, 18, 19, 20, 21, 23, 24, 26, 27, 28, 31, 34, 39, 40, 41,
     43, 45, 49, 50, 51, 52, 54, 55, 57, 58, 59, 62, 65, 70, 71, 72, 74, 76, 80, 81,
     82, 83, 85, 86, 88, 89, 90, 93, 96, 101, 102, 103, 105, 107, 111, 112, 113, 114, 116, 117])

theorem no_sym_zero_pairs_60_witness :
    ∃ S : Finset ℕ, S ⊆ Icc 1 117 ∧ (S : Set ℕ).IsAPOfLengthFree 5 ∧
      (∀ r ∈ Icc 1 58, 59 - r ∈ S ∨ 59 + r ∈ S) ∧ S.card = 60 := by
  refine ⟨points 117 maskN0_60, filter_subset _ _, free_of_mask 117 maskN0_60 (by decide +kernel),
    ?_, by decide +kernel⟩
  decide +kernel


/-- The reflection pairs with neither endpoint in the set. -/
def zeroPairs (S : Finset ℕ) : Finset ℕ :=
  (Icc 1 58).filter fun r => 59 - r ∉ S ∧ 59 + r ∉ S

theorem zeroPairs_card_eq_zero_iff (S : Finset ℕ) :
    (zeroPairs S).card = 0 ↔ ∀ r ∈ Icc 1 58, 59 - r ∈ S ∨ 59 + r ∈ S := by
  simp only [zeroPairs, card_eq_zero, filter_eq_empty_iff]
  constructor
  · intro h r hr
    by_cases hl : 59 - r ∈ S
    · exact Or.inl hl
    · exact Or.inr (by by_contra hright; exact h hr ⟨hl, hright⟩)
  · intro h r hr hempty
    exact (h r hr).elim hempty.1 hempty.2

theorem card_le_60_of_zeroPairs_card_eq_zero (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (hzero : (zeroPairs S).card = 0) :
    S.card ≤ 60 :=
  no_sym_zero_pairs_card_le_60 S inc free ((zeroPairs_card_eq_zero_iff S).mp hzero)

theorem zeroPairs_card_ge_one_of_card_69 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (size : 69 ≤ S.card) : 1 ≤ (zeroPairs S).card := by
  obtain ⟨r, hr, hL, hR⟩ := exists_sym_zero_pair_of_card_69 S inc free size
  exact card_pos.mpr ⟨r, mem_filter.mpr ⟨hr, hL, hR⟩⟩

end Erdos142Kernel

#print axioms Erdos142Kernel.cnfN0_0_Bge2_unsat
#print axioms Erdos142Kernel.no_sym_zero_pairs_pairs_le_1
#print axioms Erdos142Kernel.no_sym_zero_pairs_card_le_60
#print axioms Erdos142Kernel.no_sym_zero_pairs_60_witness
#print axioms Erdos142Kernel.card_le_60_of_zeroPairs_card_eq_zero
#print axioms Erdos142Kernel.zeroPairs_card_ge_one_of_card_69
