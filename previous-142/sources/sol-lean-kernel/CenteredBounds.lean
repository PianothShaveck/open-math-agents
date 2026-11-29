module

public import PairBounds
public import Totalizer
import MidCertificate
import Mathlib.Tactic.ByContra
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Push
import Mathlib.Tactic.SplitIfs

@[expose] public section

/-! Sharp bounds for 5-AP-free sets with their midpoint present.
The folded encoding and mathematical reductions are adapted from the local
Gemini `SatCertificates.lean`. -/

namespace Erdos142Kernel

open Finset Std.Sat
def ap5Mid1Edges : List (List Nat) :=
  (List.range 29).flatMap fun d0 =>
    let d := d0 + 1
    (List.range (117 - 4 * d)).map fun a0 =>
      let a := a0 + 1
      let pts := [a, a + d, a + 2 * d, a + 3 * d, a + 4 * d]
      let dists := (pts.map fun p => if p ≥ 59 then p - 59 else 59 - p).filter (· ≠ 0)
      dists.eraseDups

def collect2Adic : Nat → Nat → List Nat
  | _, 0 => []
  | cur, fuel + 1 => if cur ≤ 58 then cur :: collect2Adic (2 * cur) fuel else []

def pairUp : List Nat → List (List Nat)
  | a :: b :: rest => [a, b] :: pairUp rest
  | [a] => [[a]]
  | [] => []

def build2AdicPairs (m : Nat) : List (List Nat) :=
  pairUp (collect2Adic m 10)

def totTreeMid1 : TotTree :=
  let odds := (List.range 29).map fun i => 2 * i + 1
  let (chainTrees, nv) := odds.foldl (init := ([], 58)) fun (acc, nv) m =>
    let pairs := build2AdicPairs m
    let (pairTrees, nv') := pairs.foldl (init := ([], nv)) fun (pacc, pnv) pr =>
      let leaves := pr.map fun r => TotTree.leaf (r - 1, false)
      let (pt, pnv') := mergeForest leaves 27 pnv
      (pacc ++ [pt], pnv')
    let (ct, nv'') := mergeForest pairTrees 27 nv'
    (acc ++ [ct], nv'')
  (mergeForest chainTrees 27 nv).1

def cnfMid1_B31 : CNF Nat :=
  let edgeClauses := ap5Mid1Edges.map fun dists =>
    dists.map fun r => (r - 1, false)
  { clauses := (edgeClauses ++ totTreeMid1.clauses).toArray }


private theorem cnfMid1_size : cnfMid1_B31.clauses.size = 3180 := by decide +kernel

private theorem midEdgeClauses_match :
    (List.range 1653).map (Rup.clauseAt MidCertificate.database) =
      ap5Mid1Edges.map (fun dists => dists.map (fun r => (r - 1, false))) := by
  decide +kernel

private theorem midTotalizerClauses_match :
    (List.range 1527).map ((Rup.clauseAt MidCertificate.database) ∘ (1653 + ·)) =
      totTreeMid1.clauses := by
  decide +kernel

theorem cnfMid1_B31_unsat : cnfMid1_B31.Unsat := by
  apply MidCertificate.unsat _ cnfMid1_size
  rw [Rup.inputsMatch, cnfMid1_size]
  change (List.range (1653 + 1527)).map (Rup.clauseAt MidCertificate.database) =
    ap5Mid1Edges.map (fun dists => dists.map (fun r => (r - 1, false))) ++ totTreeMid1.clauses
  rw [List.range_add, List.map_append, List.map_map, midEdgeClauses_match,
    midTotalizerClauses_match]

private theorem totTreeMid1_wf : totTreeMid1.wf 58 = true := by decide +kernel
private theorem totTreeMid1_allUbGe : totTreeMid1.allUbGe 27 = true := by decide +kernel
private theorem totTreeMid1_leaves_perm :
    totTreeMid1.leaves.Perm ((List.range 58).map fun i => (i, false)) := by
  have h2 : (totTreeMid1.leaves.map Prod.fst).Nodup := by decide +kernel
  have h4 : ∀ lit ∈ totTreeMid1.leaves, lit.1 < 58 ∧ lit.2 = false := by decide +kernel
  have hnodupL : totTreeMid1.leaves.Nodup := List.Nodup.of_map Prod.fst h2
  have hnodupR : ((List.range 58).map fun i => (i, false)).Nodup :=
    (List.nodup_range).map (fun _ _ h => by injection h)
  rw [List.perm_ext_iff_of_nodup hnodupL hnodupR]
  intro ⟨v, pol⟩
  constructor
  · intro hv
    have ⟨hlt, hpol⟩ := h4 (v, pol) hv
    subst hpol
    exact List.mem_map.mpr ⟨v, List.mem_range.mpr hlt, rfl⟩
  · intro hv
    rcases List.mem_map.mp hv with ⟨i, hi, heq⟩
    injection heq with hvi hpol
    subst hvi; subst hpol
    have hmem : ∀ j < 58, (j, false) ∈ totTreeMid1.leaves := by decide +kernel
    exact hmem i (List.mem_range.mp hi)

/-- Unconditional SAT+LRAT proof (sharpening `Symmetry.lean`'s `B(S) ≤ 33`):
    for EVERY 5-AP-free `S ⊆ [1, 117]` with `59 ∈ S`, `B(S) ≤ 30`. -/
theorem mid1_pairs_le_30 (S : Finset ℕ) (free : (S : Set ℕ).IsAPOfLengthFree 5) (mid : 59 ∈ S) :
    (symPairs S).card ≤ 30 := by
  by_contra hgt
  push Not at hgt
  let baseEnv : Nat → Bool := fun i => decide (59 - (i + 1) ∈ S ∧ 59 + (i + 1) ∈ S)
  let env := totTreeMid1.assign baseEnv
  have hcount : totTreeMid1.leafCount baseEnv ≤ 27 := by
    rw [TotTree.leafCount_eq_countP, totTreeMid1_leaves_perm.countP_eq, List.countP_map]
    have hsum : (List.range 58).countP (fun i => decide ¬(59 - (i + 1) ∈ S ∧ 59 + (i + 1) ∈ S)) +
        (symPairs S).card = 58 := by
      have h2 : (List.range 58).countP (fun i => decide ¬(59 - (i + 1) ∈ S ∧ 59 + (i + 1) ∈ S)) =
          ((Icc 1 58).filter (fun r => ¬(59 - r ∈ S ∧ 59 + r ∈ S))).card := by
        rw [List.countP_eq_length_filter]
        have hIcc : ((Icc 1 58).filter (fun r => ¬(59 - r ∈ S ∧ 59 + r ∈ S))).card =
            ((Finset.range 58).filter (fun i => ¬(59 - (i + 1) ∈ S ∧ 59 + (i + 1) ∈ S))).card := by
          apply Finset.card_bij (fun r _ => r - 1)
          · intro r hr
            simp only [mem_filter, mem_Icc, mem_range] at hr ⊢
            refine ⟨by omega, ?_⟩
            have hsub : r - 1 + 1 = r := by omega
            rw [hsub]
            exact hr.2
          · intro r₁ hr₁ r₂ hr₂ h
            simp only [mem_filter, mem_Icc] at hr₁ hr₂; omega
          · intro i hi
            simp only [mem_filter, mem_range, mem_Icc] at hi ⊢
            exact ⟨i + 1, ⟨⟨by omega, by omega⟩, hi.2⟩, by omega⟩
        rw [hIcc, ← List.toFinset_card_of_nodup (List.Nodup.filter _ List.nodup_range)]
        congr 1; ext i; simp only [List.mem_toFinset, List.mem_filter, List.mem_range,
          mem_filter, mem_range, decide_eq_true_eq]
      rw [h2, symPairs, add_comm, Finset.card_filter_add_card_filter_not]
      decide +kernel
    have heq : (List.range 58).countP
        ((fun lit : Literal Nat => baseEnv lit.1 == lit.2) ∘ fun i => (i, false)) =
        (List.range 58).countP (fun i => decide ¬(59 - (i + 1) ∈ S ∧ 59 + (i + 1) ∈ S)) := by
      congr 1; funext i; simp [baseEnv]
    rw [heq]; omega
  have hall : cnfMid1_B31.eval env = true := by
    simp only [cnfMid1_B31, CNF.eval, Array.all_eq_true_iff_forall_mem, List.mem_toArray,
      List.mem_append]
    intro c hc
    rcases hc with hc | hc
    · simp only [List.mem_map] at hc
      rcases hc with ⟨dists, hdists, rfl⟩
      simp only [ap5Mid1Edges, List.mem_flatMap, List.mem_range, List.mem_map] at hdists
      rcases hdists with ⟨d0, hd0, a0, ha0, rfl⟩
      have hnot := five_forbidden S free (a0 + 1) (d0 + 1) (by omega)
      simp only [CNF.Clause.eval, List.any_map, List.any_eq_true]
      by_contra h
      push Not at h
      apply hnot
      intro j
      let p := (a0 + 1) + (j : ℕ) * (d0 + 1)
      have hp_lo : 1 ≤ p := by dsimp [p]; omega
      have hp_hi : p ≤ 117 := by
        have hj4 : (j : ℕ) ≤ 4 := by omega
        have := Nat.mul_le_mul_right (d0 + 1) hj4
        dsimp [p]; omega
      by_cases h59 : p = 59
      · change p ∈ S; rw [h59]; exact mid
      · let r := if p ≥ 59 then p - 59 else 59 - p
        have hr_pos : r ≠ 0 := by dsimp [r]; split_ifs <;> omega
        have hr_le : r ≤ 58 := by dsimp [r]; split_ifs <;> omega
        have hr_mem_pts : p ∈ [a0 + 1, a0 + 1 + (d0 + 1), a0 + 1 + 2 * (d0 + 1),
            a0 + 1 + 3 * (d0 + 1), a0 + 1 + 4 * (d0 + 1)] := by
          fin_cases j <;> simp [p]
        have hr_mem : r ∈ (([a0 + 1, a0 + 1 + (d0 + 1), a0 + 1 + 2 * (d0 + 1),
            a0 + 1 + 3 * (d0 + 1), a0 + 1 + 4 * (d0 + 1)].map
            fun q => if q ≥ 59 then q - 59 else 59 - q).filter (· ≠ 0)).eraseDups := by
          rw [List.mem_eraseDups]
          simp only [List.mem_filter, List.mem_map, decide_eq_true_eq]
          exact ⟨⟨p, hr_mem_pts, rfl⟩, hr_pos⟩
        have hfalse := h r hr_mem
        have hout : env (r - 1) = baseEnv (r - 1) :=
          totTreeMid1.assign_outside baseEnv (r - 1)
            (totTreeMid1.not_inRanges_lt_leafBound 58 (r - 1) totTreeMid1_wf (by omega))
        simp only [Function.comp_apply, hout, baseEnv, beq_false,
          show r - 1 + 1 = r by omega] at hfalse
        have hpair : 59 - r ∈ S ∧ 59 + r ∈ S := by
          by_contra hn
          apply hfalse
          simp [hn]
        by_cases hge : p ≥ 59
        · have heq : p = 59 + r := by dsimp [r]; simp only [hge, ↓reduceIte]; omega
          change p ∈ S; rw [heq]; exact hpair.2
        · have heq : p = 59 - r := by dsimp [r]; simp only [hge, ↓reduceIte]; omega
          change p ∈ S; rw [heq]; exact hpair.1
    · exact totTreeMid1.clauses_eval_true baseEnv 58 27 totTreeMid1_wf totTreeMid1_allUbGe hcount c hc
  exact Bool.noConfusion (hall.symm.trans (cnfMid1_B31_unsat env))

/-- Corollary: every reflection-symmetric 5-AP-free `S ⊆ [1, 117]` containing `59`
    has `|S| ≤ 61` (exact optimum; sharpens `Symmetry.lean`'s `≤ 67`). -/
theorem symmetric_mid1_le_61 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (mid : 59 ∈ S)
    (refl : ∀ x ∈ Icc 1 117, x ∈ S ↔ 118 - x ∈ S) : S.card ≤ 61 := by
  have hB := mid1_pairs_le_30 S free mid
  have hdecomp := card_decomp_117 S inc
  have hZ0 : (asymPairs S).card = 0 := by
    unfold asymPairs
    rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
    intro r hr
    simp only [mem_Icc] at hr
    have hiff := refl (59 - r) (mem_Icc.mpr ⟨by omega, by omega⟩)
    have heq : 118 - (59 - r) = 59 + r := by omega
    rw [heq] at hiff
    simp [hiff]
  simp [mid, hZ0] at hdecomp
  omega

/-- Corollary: every 5-AP-free `S ⊆ [1, 117]` with `|S| ≥ 69` and `59 ∈ S`
    has at least 8 reflection-mismatched pairs (`d_asym(S) ≥ 8`). -/
theorem asymmetry_ge_8_of_mid1_69 (S : Finset ℕ) (inc : S ⊆ Icc 1 117)
    (free : (S : Set ℕ).IsAPOfLengthFree 5) (hcard : 69 ≤ S.card) (mid : 59 ∈ S) :
    8 ≤ (asymPairs S).card := by
  have hB := mid1_pairs_le_30 S free mid
  have hdecomp := card_decomp_117 S inc
  simp [mid] at hdecomp
  omega

/-- Bitmask of the verified sharp symmetric witness with `59 ∈ S`: `B(S) = 30`, `|S| = 61`. -/
def maskMid1_61 : ℕ :=
  let D := [2, 5, 6, 9, 11, 13, 14, 16, 17, 19, 20, 25, 33, 35, 36, 37, 39, 42, 43,
            44, 46, 48, 49, 51, 52, 53, 54, 56, 57, 58]
  let pts := 59 :: D.flatMap fun r => [59 - r, 59 + r]
  pts.foldl (fun acc x => acc ||| (1 <<< x)) 0
theorem mid1_pairs_30_witness :
    ∃ S : Finset ℕ, S ⊆ Icc 1 117 ∧ (S : Set ℕ).IsAPOfLengthFree 5 ∧
      59 ∈ S ∧ (∀ x ∈ Icc 1 117, x ∈ S ↔ 118 - x ∈ S) ∧ (symPairs S).card = 30 ∧ S.card = 61 := by
  refine ⟨points 117 maskMid1_61, filter_subset _ _, free_of_mask 117 maskMid1_61 (by decide +kernel),
    by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel⟩


end Erdos142Kernel

#print axioms Erdos142Kernel.cnfMid1_B31_unsat
#print axioms Erdos142Kernel.mid1_pairs_le_30
#print axioms Erdos142Kernel.symmetric_mid1_le_61
#print axioms Erdos142Kernel.asymmetry_ge_8_of_mid1_69
#print axioms Erdos142Kernel.mid1_pairs_30_witness
