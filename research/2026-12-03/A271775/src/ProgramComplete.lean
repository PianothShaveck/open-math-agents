import Complete
import ProgramCount

namespace A271775.Multiplicity

open OrderedFourSquares

theorem program_one_iff {n : ℕ} :
    Nat.card (ProgramRep n) = 1 ↔ Nat.card (Rep n) = 1 ∧ ∀ a : Rep n, ¬Extra a := by
  rw [Nat.card_congr (programEquiv n)]
  simp only [Nat.card_eq_one_iff_unique]
  constructor
  · rintro ⟨hs,⟨p⟩⟩
    refine ⟨⟨⟨fun a b => Sum.inl.inj (hs.elim (Sum.inl a) (Sum.inl b))⟩,
      ⟨Sum.elim id Subtype.val p⟩⟩,?_⟩
    intro a ha
    have hc := hs.elim (Sum.inl a) (Sum.inr ⟨a,ha⟩)
    cases hc
  · rintro ⟨⟨hs,⟨p⟩⟩,hn⟩
    refine ⟨⟨?_⟩,⟨Sum.inl p⟩⟩
    intro a b
    rcases a with a | ⟨a,ha⟩
    · rcases b with b | ⟨b,hb⟩
      · exact congrArg Sum.inl (hs.elim a b)
      · exact (hn b hb).elim
    · exact (hn a ha).elim

theorem program_one_period {n : ℕ} (hn : Even n) :
    Nat.card (ProgramRep (16*n)) = 1 ↔ Nat.card (ProgramRep n) = 1 := by
  rw [program_one_iff,program_one_iff,count_period hn]
  constructor
  · rintro ⟨h,hs⟩
    exact ⟨h,fun a ha => hs (scale a) ((extra_scale_iff a).2 ha)⟩
  · rintro ⟨h,hs⟩
    refine ⟨h,?_⟩
    intro a ha
    obtain ⟨p,rfl⟩ := scale_surjective hn a
    exact hs p ((extra_scale_iff p).1 ha)

theorem program_one_power {s : ℕ} (hs : Even s) (k : ℕ) :
    Nat.card (ProgramRep (16^k*s)) = 1 ↔ Nat.card (ProgramRep s) = 1 := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ',mul_assoc,program_one_period (hs.mul_left _),ih]

private theorem program_one_by_witness {n : ℕ} (a : Rep n)
    (hcount : Nat.card (Rep n) = 1) :
    Nat.card (ProgramRep n) = 1 ↔ ¬Extra a := by
  rw [program_one_iff]
  have hs := (Nat.card_eq_one_iff_unique.mp hcount).1
  constructor
  · intro h
    exact h.2 a
  · intro hn
    refine ⟨hcount,?_⟩
    intro b hb
    rw [hs.elim b a] at hb
    exact hn hb

def programSeeds : List ℕ := [8,24,56,120,632]

private theorem program_seed {s : ℕ} (hs : s ∈ evenSeeds) :
    Nat.card (ProgramRep s) = 1 ↔ s ∈ programSeeds := by
  have hc := evenSeeds_count hs
  simp [evenSeeds] at hs
  rcases hs with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · rw [program_one_by_witness ⟨2,2,0,0,0,by decide,by decide,by decide,by decide⟩ hc]
    unfold Extra programSeeds
    decide
  · rw [program_one_by_witness ⟨2,2,0,4,0,by decide,by decide,by decide,by decide⟩ hc]
    unfold Extra programSeeds
    decide
  · rw [program_one_by_witness witness46 hc]
    unfold Extra programSeeds witness46
    decide
  · rw [program_one_by_witness ⟨6,2,0,4,2,by decide,by decide,by decide,by decide⟩ hc]
    unfold Extra programSeeds
    decide
  · rw [program_one_by_witness ⟨8,4,2,6,2,by decide,by decide,by decide,by decide⟩ hc]
    unfold Extra programSeeds
    decide
  · rw [program_one_by_witness witness248 hc]
    unfold Extra programSeeds witness248
    decide
  · rw [program_one_by_witness witness376 hc]
    unfold Extra programSeeds witness376
    decide
  · rw [program_one_by_witness ⟨16,12,6,14,2,by decide,by decide,by decide,by decide⟩ hc]
    unfold Extra programSeeds
    decide

private theorem program_zero : Nat.card (ProgramRep 0) = 1 := by
  apply (program_one_by_witness ⟨0,0,0,0,0,by decide,by decide,by decide,by decide⟩ count_zero).2
  unfold Extra
  decide

private theorem program_odd {n : ℕ} (hn : n ∈ oddSeeds) : Nat.card (ProgramRep n) = 1 := by
  have hc := oddSeeds_count hn
  simp [oddSeeds] at hn
  rcases hn with rfl|rfl|rfl
  · apply (program_one_by_witness ⟨1,1,0,1,0,by decide,by decide,by decide,by decide⟩ hc).2
    unfold Extra
    decide
  · apply (program_one_by_witness ⟨1,1,0,3,0,by decide,by decide,by decide,by decide⟩ hc).2
    unfold Extra
    decide
  · apply (program_one_by_witness ⟨3,3,2,5,0,by decide,by decide,by decide,by decide⟩ hc).2
    unfold Extra
    decide

theorem classify_program_complete (n : ℕ) :
    Nat.card (ProgramRep n) = 1 ↔ n = 0 ∨ n ∈ oddSeeds ∨
      ∃ k s : ℕ, s ∈ programSeeds ∧ n = 16^k*s := by
  constructor
  · intro h
    have hw : Nat.card (Written n) = 1 :=
      (written_card n).symm.trans (program_one_iff.mp h).1
    rcases (classify_written_complete n).mp hw with hzero | hodd | ⟨k,s,hs,rfl⟩
    · exact Or.inl hzero
    · exact Or.inr (Or.inl hodd)
    · exact Or.inr (Or.inr ⟨k,s,(program_seed hs).mp
        ((program_one_power (seed_even hs).1 k).mp h),rfl⟩)
  · rintro (rfl | hodd | ⟨k,s,hs,rfl⟩)
    · exact program_zero
    · exact program_odd hodd
    · have he : s ∈ evenSeeds := by
        simp [programSeeds] at hs
        rcases hs with rfl|rfl|rfl|rfl|rfl <;> decide
      exact (program_one_power (seed_even he).1 k).mpr ((program_seed he).mpr hs)

#print axioms classify_program_complete

end A271775.Multiplicity
