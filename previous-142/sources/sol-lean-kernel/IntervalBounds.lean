module

public import APCnf
public import Totalizer

@[expose] public section

/-! Interpret a totalizer refutation as a bound on the largest 5-AP-free set. -/

namespace Erdos142Kernel

open Std.Sat Finset

def missingLeaves (n : Nat) : List (Literal Nat) :=
  (List.range n).map fun i => (i, false)

def intervalTotalizer (n bound : Nat) : TotTree :=
  (mergeForest ((missingLeaves n).map TotTree.leaf) (n - bound - 1) n).1

def intervalCnf (n bound : Nat) (forced : List Nat := []) : CNF Nat :=
  let units := forced.map fun i => [(i, true)]
  { clauses := (ap5Clauses n ++ (intervalTotalizer n bound).clauses ++ units).toArray }

private theorem missing_count (n : ℕ) (S : Finset ℕ) (inc : S ⊆ Icc 1 n) :
    (List.range n).countP (fun i => decide (i + 1 ∉ S)) + S.card = n := by
  let absent := (Finset.range n).filter fun i => i + 1 ∉ S
  have hcount : (List.range n).countP (fun i => decide (i + 1 ∉ S)) = absent.card := by
    rw [List.countP_eq_length_filter]
    rw [← List.toFinset_card_of_nodup (List.Nodup.filter _ List.nodup_range)]
    congr 1
    ext i
    simp [absent]
  have hpresent : ((Finset.range n).filter (fun i => i + 1 ∈ S)).card = S.card := by
    apply Finset.card_bij (fun i _ => i + 1)
    · intro i hi
      exact (Finset.mem_filter.mp hi).2
    · intro i _ j _ eq
      omega
    · intro j hj
      have hj' := Finset.mem_Icc.mp (inc hj)
      refine ⟨j - 1, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), ?_⟩, by omega⟩
      rwa [show j - 1 + 1 = j by omega]
  rw [hcount, ← hpresent, add_comm]
  exact (Finset.card_filter_add_card_filter_not (s := Finset.range n) (fun i => i + 1 ∈ S)).trans
    (Finset.card_range n)

theorem r_le_of_intervalCnf_unsat (n bound : Nat) (forced : List Nat := [])
    (hwf : (intervalTotalizer n bound).wf n = true)
    (hge : (intervalTotalizer n bound).allUbGe (n - bound - 1) = true)
    (hleaves : (intervalTotalizer n bound).leaves = missingLeaves n)
    (hu : (intervalCnf n bound forced).Unsat)
    (hforced : ∀ S : Finset ℕ, S ⊆ Icc 1 n → (S : Set ℕ).IsAPOfLengthFree 5 →
      bound < S.card → ∀ i ∈ forced, i < n ∧ i + 1 ∈ S) :
    Set.IsAPOfLengthFree.maxCard 5 n ≤ bound := by
  apply r_le_of_card_le
  intro S inc free
  by_contra! hgt
  let tree := intervalTotalizer n bound
  let baseEnv : Nat → Bool := fun i => decide (i + 1 ∈ S)
  let env := tree.assign baseEnv
  have hcnt : tree.leafCount baseEnv ≤ n - bound - 1 := by
    change (intervalTotalizer n bound).leafCount baseEnv ≤ _
    rw [TotTree.leafCount_eq_countP, hleaves, missingLeaves, List.countP_map]
    have heq : (fun i : Nat => baseEnv i == false) = fun i => decide (i + 1 ∉ S) := by
      funext i
      by_cases hi : i + 1 ∈ S <;> simp [baseEnv, hi]
    change (List.range n).countP (fun i : Nat => baseEnv i == false) ≤ _
    rw [heq]
    have h := missing_count n S inc
    omega
  have henv : ∀ i < n, env i = decide (i + 1 ∈ S) := fun i hi =>
    tree.assign_outside baseEnv i (tree.not_inRanges_lt_leafBound n i hwf hi)
  have hs : (intervalCnf n bound forced).eval env = true := by
    simp only [intervalCnf, CNF.eval, Array.all_eq_true_iff_forall_mem, List.mem_toArray,
      List.mem_append]
    intro c hc
    rcases hc with (hc | hc) | hc
    · exact ap5Clauses_eval_true n S free env henv c hc
    · exact tree.clauses_eval_true baseEnv n (n - bound - 1) hwf hge hcnt c hc
    · obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hc
      obtain ⟨hlt, hmem⟩ := hforced S inc free hgt i hi
      simp [CNF.Clause.eval_cons, CNF.Clause.eval_nil, henv i hlt, hmem]
  exact Bool.noConfusion (hs.symm.trans (hu env))

/-- A set that reaches the prefix bound plus the size of its tail contains the entire tail. -/
theorem tail_subset_of_prefix_bound {S : Finset ℕ} {n m b : ℕ}
    (inc : S ⊆ Icc 1 n) (free : (S : Set ℕ).IsAPOfLengthFree 5)
    (hprefix : Set.IsAPOfLengthFree.maxCard 5 m ≤ b) (hcard : b + (n - m) ≤ S.card) :
    Icc (m + 1) n ⊆ S := by
  have hsub : S \ Icc 1 m ⊆ Icc (m + 1) n := by
    intro x hx
    obtain ⟨hx, hx'⟩ := Finset.mem_sdiff.mp hx
    obtain ⟨hxlo, hxhi⟩ := Finset.mem_Icc.mp (inc hx)
    have hnot : ¬ (1 ≤ x ∧ x ≤ m) := fun h => hx' (Finset.mem_Icc.mpr h)
    exact Finset.mem_Icc.mpr ⟨by omega, hxhi⟩
  have hdiff := card_sdiff_window_ge S free 0 m
  simp only [Nat.zero_add] at hdiff
  have hsize : (Icc (m + 1) n).card ≤ (S \ Icc 1 m).card := by
    rw [Nat.card_Icc]
    omega
  rw [← Finset.eq_of_subset_of_card_le hsub hsize]
  exact sdiff_subset

end Erdos142Kernel

#print axioms Erdos142Kernel.r_le_of_intervalCnf_unsat
#print axioms Erdos142Kernel.tail_subset_of_prefix_bound
