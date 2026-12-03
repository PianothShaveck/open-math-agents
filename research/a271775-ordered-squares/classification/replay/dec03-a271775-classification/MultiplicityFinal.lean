import GeometryComplete
import MultiplicityReduction
import MultiplicityRotationProof
import MultiplicitySeedCounts
import MultiplicityTwiceWitnesses
import MultiplicityEightWitnesses
import MultiplicityWritten

namespace A271775.Multiplicity

open OrderedFourSquares

theorem oddSeeds_count {n : ℕ} (h : n ∈ oddSeeds) : Nat.card (Rep n) = 1 := by
  simp [oddSeeds] at h
  rcases h with rfl|rfl|rfl
  · exact count_three
  · exact count_eleven
  · exact count_forty_seven

theorem evenSeeds_count {n : ℕ} (h : n ∈ evenSeeds) : Nat.card (Rep n) = 1 := by
  simp [evenSeeds] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact count_eight
  · exact count_twenty_four
  · exact count_46
  · exact count_fifty_six
  · exact count_one_twenty
  · exact count_248
  · exact count_376
  · exact count_six_thirty_two

theorem listed_have_one {n : ℕ} (h : n = 0 ∨ n ∈ oddSeeds ∨
    ∃ k s : ℕ, s ∈ evenSeeds ∧ n = 16^k*s) : Nat.card (Rep n) = 1 := by
  rcases h with rfl|hodd|⟨k,s,hseed,rfl⟩
  · exact count_zero
  · exact oddSeeds_count hodd
  · rw [count_power_16 (seed_even hseed).1]
    exact evenSeeds_count hseed

/-- The two remaining finite cases are checked by the C++ replay. In each
    of these fields, the reduced norm is the odd core itself. -/
structure FiniteOddCoreNonseeds : Prop where
  odd : ∀ u : ℕ, Odd u → ¬oddCovered 1 u → u ∉ oddSeeds → 2 ≤ Nat.card (Rep u)
  four : ∀ u : ℕ, Odd u → ¬oddCovered 2 u → 2 ≤ Nat.card (Rep (4*u))

theorem classify_of_finite (finite : FiniteOddCoreNonseeds) (n : ℕ) :
    Nat.card (Rep n) = 1 ↔ n = 0 ∨ n ∈ oddSeeds ∨
      ∃ k s : ℕ, s ∈ evenSeeds ∧ n = 16^k*s := by
  apply classify modularGeometry Geometry.Multiplicity.scaleNine Geometry.Multiplicity.rotateSeven _ n
  refine ⟨?_,?_,finite.four,?_⟩
  · intro u hu hb
    exact ⟨oddSeeds_count,finite.odd u hu hb⟩
  · intro u hu hb
    refine ⟨?_,twice_finite_nonseeds hu hb⟩
    intro h
    subst u
    exact count_46
  · intro u hu hb
    refine ⟨fun hs => evenSeeds_count ?_,eight_finite_nonseeds hu hb⟩
    simp [eightCores] at hs
    simp [evenSeeds]
    omega

#print axioms listed_have_one
#print axioms classify_of_finite

theorem classify_written (finite : FiniteOddCoreNonseeds) (n : ℕ) :
    Nat.card (Written n) = 1 ↔ n = 0 ∨ n ∈ oddSeeds ∨
      ∃ k s : ℕ, s ∈ evenSeeds ∧ n = 16^k*s := by
  rw [← written_card]
  exact classify_of_finite finite n

#print axioms classify_written

end A271775.Multiplicity
