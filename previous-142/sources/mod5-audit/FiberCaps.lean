import FormalConjectures.ErdosProblems.«142»

/-! Finite hitting-set certificates for the maximum size of an individual
    residue class in the modulo-five search for Erdős problem 142. -/
namespace Erdos142FiberCaps

open Finset

/-- The minimum-cardinality transversal question for a finite family. -/
def canHit : ℕ → List (List ℕ) → Bool
  | 0, family => family.isEmpty
  | k+1, family =>
    match family with
    | [] => true
    | edge :: rest => edge.any fun x => canHit k (rest.filter fun row => !(row.contains x))

theorem canHit_of_transversal {H : Finset ℕ} {k : ℕ} {family : List (List ℕ)}
    (size : H.card ≤ k) (hits : ∀ e ∈ family, ∃ x ∈ H, x ∈ e) : canHit k family = true := by
  induction k generalizing H family with
  | zero =>
    have hH : H = ∅ := card_eq_zero.mp (by omega)
    cases family with
    | nil => rfl
    | cons e rest => simpa [hH] using hits e (by simp)
  | succ k ih =>
    cases family with
    | nil => rfl
    | cons e rest =>
      obtain ⟨x,hx,he⟩ := hits e (by simp)
      apply List.any_eq_true.mpr
      refine ⟨x,he,ih (H := H.erase x) ?_ ?_⟩
      · rw [card_erase_of_mem hx]
        omega
      · intro row hr
        obtain ⟨member,missing⟩ := List.mem_filter.mp hr
        obtain ⟨y,hy,hrow⟩ := hits row (by simp [member])
        refine ⟨y,mem_erase.mpr ⟨?_,hy⟩,hrow⟩
        rintro rfl
        simp [hrow] at missing

def rows23 : List (List ℕ) := (List.range 5).flatMap fun d =>
  (List.range (23-4*(d+1))).map fun t =>
    (List.range 5).map fun j => t+1+j*(d+1)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 12000000 in
theorem need_seven : canHit 6 rows23 = false := by decide +kernel

theorem upper23 (S : Finset ℕ) (inc : S ⊆ Icc 1 23)
    (free : ∀ a d : ℕ, 0 < d → ¬ ∀ j : Fin 5, a + (j : ℕ)*d ∈ S) :
    S.card ≤ 16 := by
  by_contra! large
  let H := Icc 1 23 \ S
  have hc : H.card ≤ 6 := by
    rw [show H.card = (Icc 1 23).card - S.card from card_sdiff_of_subset inc]
    simp
    omega
  have hit := canHit_of_transversal (family := rows23) hc (by
    intro edge he
    obtain ⟨d,hd,hrow⟩ := List.mem_flatMap.mp he
    obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hrow
    have hd' := List.mem_range.mp hd
    have ht' := List.mem_range.mp ht
    have ex : ∃ j : Fin 5, t+1+(j : ℕ)*(d+1) ∉ S := by
      by_contra! all
      exact free (t+1) (d+1) (by omega) all
    obtain ⟨j,hj⟩ := ex
    have h4 : (j : ℕ) * (d + 1) ≤ 4*(d+1) :=
      Nat.mul_le_mul_right (d+1) (by omega)
    refine ⟨_, mem_sdiff.mpr ⟨mem_Icc.mpr ⟨by omega,by omega⟩,hj⟩, ?_⟩
    exact List.mem_map.mpr ⟨j,List.mem_range.mpr j.isLt,rfl⟩)
  rw [need_seven] at hit
  contradiction

theorem upper24 (S : Finset ℕ) (inc : S ⊆ Icc 1 24)
    (free : ∀ a d : ℕ, 0 < d → ¬ ∀ j : Fin 5, a + (j : ℕ)*d ∈ S) :
    S.card ≤ 17 := by
  let T := S.erase 24
  have small : T ⊆ Icc 1 23 := by
    intro x hx
    obtain ⟨ne,hs⟩ := mem_erase.mp hx
    have h := mem_Icc.mp (inc hs)
    exact mem_Icc.mpr ⟨h.1,by omega⟩
  have ub := upper23 T small (fun a d hd h => free a d hd (fun j => (mem_erase.mp (h j)).2))
  by_cases h : 24 ∈ S
  · have eq : T.card = S.card - 1 := card_erase_of_mem h
    omega
  · simpa [T,erase_eq_of_notMem h] using ub.trans (by decide : 16 ≤ 17)

/-- The one-based indices of the occupied sites in a finite arithmetic progression. -/
def occupied (S : Finset ℕ) (start stride width : ℕ) : Finset ℕ :=
  (Icc 1 width).filter fun i => start + stride*(i-1) ∈ S

theorem occupied_free (S : Finset ℕ) (start stride width : ℕ) (pos : 0 < stride)
    (free : ∀ a d : ℕ, 0 < d → ¬ ∀ j : Fin 5, a + (j : ℕ)*d ∈ S) :
    ∀ a d : ℕ, 0 < d → ¬ ∀ j : Fin 5, a + (j : ℕ)*d ∈ occupied S start stride width := by
  intro a d hd all
  have h := (mem_Icc.mp (mem_filter.mp (all 0)).1).1
  have ha : 1 ≤ a := by simpa using h
  obtain ⟨b,rfl⟩ := Nat.exists_eq_add_of_le ha
  apply free (start + stride*b) (stride*d) (Nat.mul_pos pos hd)
  intro j
  have member := (mem_filter.mp (all j)).2
  have eq : 1 + b + (j : ℕ)*d - 1 = b + (j : ℕ)*d := by omega
  rw [eq] at member
  convert member using 1; ring

theorem occupied_caps (S : Finset ℕ) (start stride : ℕ) (pos : 0 < stride)
    (free : ∀ a d : ℕ, 0 < d → ¬ ∀ j : Fin 5, a + (j : ℕ)*d ∈ S) :
    (occupied S start stride 23).card ≤ 16 ∧ (occupied S start stride 24).card ≤ 17 :=
  ⟨upper23 _ (filter_subset _ _) (occupied_free S start stride 23 pos free),
   upper24 _ (filter_subset _ _) (occupied_free S start stride 24 pos free)⟩

end Erdos142FiberCaps
#print axioms Erdos142FiberCaps.upper23

#print axioms Erdos142FiberCaps.occupied_caps
