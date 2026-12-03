import MultiplicityRanges
import MultiplicityReduction

namespace A271775.Multiplicity

open OrderedFourSquares

structure Coordinates where
  x : ℕ
  y : ℕ
  z : ℕ
  w : ℕ
  d : ℕ
deriving DecidableEq

def decode (code : ℕ) : Coordinates :=
  ⟨code%1024,(code/1024)%1024,(code/1024^2)%1024,(code/1024^3)%1024,code/1024^4⟩

def Coordinates.Valid (t : Coordinates) (n : ℕ) : Prop :=
  t.x^2+t.y^2+t.z^2+t.w^2 = n ∧ t.x = t.y+t.d^2 ∧ t.z ≤ t.y ∧ t.z ≤ t.w

instance (t n) : Decidable (Coordinates.Valid t n) := by unfold Coordinates.Valid; infer_instance

def Coordinates.representation {t : Coordinates} {n : ℕ} (h : t.Valid n) : Rep n :=
  ⟨t.x,t.y,t.z,t.w,t.d,h.1,h.2.1,h.2.2.1,h.2.2.2⟩

def ValidPair (n : ℕ) (p : ℕ × ℕ) : Prop :=
  (decode p.1).Valid n ∧ (decode p.2).Valid n ∧ decode p.1 ≠ decode p.2

instance (n p) : Decidable (ValidPair n p) := by unfold ValidPair; infer_instance

private theorem pair_count {n p} (h : ValidPair n p) : 2 ≤ Nat.card (Rep n) := by
  apply card_ge_two (a := Coordinates.representation h.1) (b := Coordinates.representation h.2.1)
  intro he
  have he' := congrArg (fun r : Rep n => (⟨r.x,r.y,r.z,r.w,r.d⟩ : Coordinates)) he
  exact h.2.2 he'

abbrev WitnessBlock := ℕ × List (ℕ × ℕ)

def checkLine (factor : ℕ) (seeds : List ℕ) (u : ℕ) (p : ℕ × ℕ) : Bool :=
  seeds.contains u || decide (ValidPair (factor*u) p)

def checkEntries (check : ℕ → (ℕ × ℕ) → Bool) (step : ℕ) :
    ℕ → List (ℕ × ℕ) → Bool
  | _, [] => true
  | start, p::ps => check start p && checkEntries check step (start+step) ps

private theorem entries_sound {check : ℕ → (ℕ × ℕ) → Bool} {step start k : ℕ}
    {pairs : List (ℕ × ℕ)} (h : checkEntries check step start pairs = true)
    (hk : k < pairs.length) : ∃ p, check (start+step*k) p = true := by
  induction pairs generalizing start k with
  | nil => simp at hk
  | cons p ps ih =>
    rw [checkEntries,Bool.and_eq_true] at h
    obtain ⟨h0,h1⟩ := h
    cases k with
    | zero => exact ⟨p,by simpa using h0⟩
    | succ k =>
      have h' := ih h1 (show k < ps.length by simpa using hk)
      simpa only [Nat.mul_succ, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using h'

def checkBlock (factor : ℕ) (cut : ℕ → ℕ) (seeds : List ℕ) (row : WitnessBlock) : Bool :=
  (row.2.length == (Progression.mk row.1 56 (cut row.1)).count) &&
  checkEntries (checkLine factor seeds) 56 row.1 row.2

def oddOffsets : List ℕ := (List.range 56).filter fun r => r%2 == 1

theorem complete_even_rows {factor : ℕ} {cut : ℕ → ℕ} {seeds : List ℕ}
    {rows : List WitnessBlock} (hkeys : rows.map Prod.fst = oddOffsets)
    (hrows : rows.all (checkBlock factor cut seeds) = true)
    {u : ℕ} (h : ∃ p ∈ sevenProgressions cut, p.Contains u) (hs : u ∉ seeds) :
    2 ≤ Nat.card (Rep (factor*u)) := by
  obtain ⟨p,hp,k,hk,hu⟩ := h
  obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hp
  have hr' : r ∈ rows.map Prod.fst := by rw [hkeys]; exact hr
  obtain ⟨row,hrow,heq⟩ := List.mem_map.mp hr'
  have hrcheck := List.all_eq_true.mp hrows row hrow
  rw [checkBlock,Bool.and_eq_true] at hrcheck
  obtain ⟨hlen,hcheck⟩ := hrcheck
  have hlen' : row.2.length = (Progression.mk r 56 (cut r)).count := by
    change (row.2.length == (Progression.mk row.1 56 (cut row.1)).count) = true at hlen
    rw [heq] at hlen
    simpa using hlen
  have hcheck' : checkEntries (checkLine factor seeds) 56 r row.2 = true := by
    change checkEntries (checkLine factor seeds) 56 row.1 row.2 = true at hcheck
    simpa only [heq] using hcheck
  have hkl : k < row.2.length := by simpa only [hlen'] using hk
  obtain ⟨code,hcode⟩ := entries_sound hcheck' hkl
  have hu' : u = r+56*k := hu
  rw [← hu'] at hcode
  have hs' : seeds.contains u = false := by
    cases hcontains : seeds.contains u
    · rfl
    · exact (hs (List.contains_iff_mem.mp hcontains)).elim
  change (seeds.contains u || decide (ValidPair (factor*u) code)) = true at hcode
  rw [hs',Bool.false_or] at hcode
  exact pair_count (of_decide_eq_true hcode)

end A271775.Multiplicity
