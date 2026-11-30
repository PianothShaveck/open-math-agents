import OMAReductions.R_oeis_a175931_R1
import Mathlib.Tactic

/-! Conditional consequences of A175931 for twin-prime centers.
The partition identities are diptobiswas's threeCounts, PR #140780. -/
namespace SequenceBridge
open Finset OMA.S_oeis_a175931 OMA.R_oeis_a175931_R1

def Center (u : ℕ) := 1 ≤ u ∧ (6*u-1).Prime ∧ (6*u+1).Prime
instance (u : ℕ) : Decidable (Center u) := by unfold Center; infer_instance

def indicator (u : ℕ) : ℕ := if Center u then 1 else 0
def pairs (m : ℕ) := (range (m+1)).filter fun u => 2*u ≤ m ∧ Center u ∧ Center (m-u)
def P (m : ℕ) := (pairs m).card
def strict (m : ℕ) := (pairs m).filter fun u => 2*u < m
def D (m : ℕ) := (strict m).card
abbrev Complete := type_of% @OMA.S_oeis_a175931.main

theorem counts (m : ℕ) (hm : 2 ≤ m) :
    A129363 (3*m-1) = P m + indicator (m-1) ∧
    A129363 (3*m) = P m + D m ∧
    A129363 (3*m+1) = P m + indicator m := by
  exact threeCounts m hm

theorem center_iff (m : ℕ) (hm : 2 ≤ m) :
    3*m ∈ S ↔ D m = indicator (m-1) ∧ D m = indicator m := by
  obtain ⟨hl,hc,hr⟩ := counts m hm
  change (2 ≤ 3*m ∧ _ ∧ _) ↔ _
  rw [hl,hc,hr]
  omega

theorem left_iff (m : ℕ) (hm : 3 ≤ m) :
    3*m-1 ∈ S ↔ D m = indicator (m-1) ∧ P (m-1) = P m := by
  obtain ⟨hl,hc,_⟩ := counts m (by omega)
  have prev := (counts (m-1) (by omega)).2.2
  change (2 ≤ 3*m-1 ∧ _ ∧ _) ↔ _
  rw [show 3*m-1-1=3*(m-1)+1 by omega, show 3*m-1+1=3*m by omega, hl,hc,prev]
  omega

theorem right_iff (m : ℕ) (hm : 2 ≤ m) :
    3*m+1 ∈ S ↔ D m = indicator m ∧ P m = P (m+1) := by
  obtain ⟨_,hc,hr⟩ := counts m hm
  have nextEq := (counts (m+1) (by omega)).1
  change (2 ≤ 3*m+1 ∧ _ ∧ _) ↔ _
  rw [show 3*m+1-1=3*m by omega, show 3*m+1+1=3*(m+1)-1 by omega, hc,hr,nextEq]
  simp only [Nat.add_sub_cancel]
  omega

theorem beyond (h : Complete) {n : ℕ} (hn : 2103 < n) : n ∉ S := by
  rw [h]
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

private theorem center_one : Center 1 := by decide

theorem free_rep {m : ℕ} (hm : 3 ≤ m) (h : Center (m-1)) : 0 < D m := by
  have h1 : 1 ∈ strict m := by
    simp only [strict,pairs,mem_filter,mem_range]
    exact ⟨⟨by omega,by omega,center_one,h⟩,by omega⟩
  exact Finset.card_pos.mpr ⟨1,h1⟩

/-- A missing strict sum beyond the finite prefix must itself be a twin center. -/
theorem sum_or_center (complete : Complete) {m : ℕ} (hm : 701 < m) :
    0 < D m ∨ Center m := by
  by_contra! h
  obtain ⟨hz,hn⟩ := h
  have hp : ¬ Center (m-1) := fun hc => (by have := free_rep (by omega) hc; omega)
  have hs : 3*m ∈ S := (center_iff m (by omega)).2 (by simp [indicator,hn,hp]; omega)
  exact beyond complete (by omega) hs

theorem strict_exists {m : ℕ} (h : 0 < D m) :
    ∃ u v, Center u ∧ Center v ∧ u < v ∧ u+v=m := by
  obtain ⟨u, hu⟩ := Finset.card_pos.mp h
  change u ∈ strict m at hu
  simp only [strict,pairs,mem_filter,mem_range] at hu
  exact ⟨u,m-u,hu.1.2.2.1,hu.1.2.2.2,by omega,by omega⟩

theorem center_mod_five {u : ℕ} (h : Center u) :
    u = 1 ∨ u%5=0 ∨ u%5=2 ∨ u%5=3 := by
  obtain ⟨hu,hl,hr⟩ := h
  by_contra! hh
  have exc {q : ℕ} (p : q.Prime) (hq : 5 ∣ q) : q = 5 :=
    ((Nat.dvd_prime p).mp hq |>.resolve_left (by decide)).symm
  have r : u%5=1 ∨ u%5=4 := by omega
  rcases r with r | r
  · have := exc hl (by omega)
    omega
  · have := exc hr (by omega)
    omega

/-- For m=0 or 2 mod 7 the exceptional addend 1 would have a composite partner. -/
theorem no_partner_one {m : ℕ} (large : 701 < m) (res : m%7=0 ∨ m%7=2) :
    ¬ Center (m-1) := by
  rintro ⟨_,hl,hr⟩
  have exc {q : ℕ} (p : q.Prime) (hq : 7 ∣ q) : q = 7 :=
    ((Nat.dvd_prime p).mp hq |>.resolve_left (by decide)).symm
  rcases res with h | h
  · have := exc hl (by omega); omega
  · have := exc hr (by omega); omega

/-- Every m in the indicated progression has two distinct summands of the prescribed class. -/
theorem progression (complete : Complete) {m r : ℕ} (large : 701 < m)
    (rr : r=2 ∨ r=3) (rm : m%5=(2*r)%5) (rs : m%7=0 ∨ m%7=2) :
    ∃ u v, Center u ∧ Center v ∧ u%5=r ∧ v%5=r ∧ u<v ∧ u+v=m := by
  have nc : ¬ Center m := by intro h; have := center_mod_five h; rcases rr with rfl|rfl <;> omega
  obtain ⟨u,v,hu,hv,lt,eq⟩ := strict_exists ((sum_or_center complete large).resolve_right nc)
  have h1 : u ≠ 1 := by
    rintro rfl; apply no_partner_one large rs; simpa [show m-1=v by omega] using hv
  have h2 : v ≠ 1 := by have := hu.1; omega
  have ures := (center_mod_five hu).resolve_left h1
  have vres := (center_mod_five hv).resolve_left h2
  refine ⟨u,v,hu,hv,?_,?_,lt,eq⟩ <;> rcases rr with rfl|rfl <;> omega

end SequenceBridge
