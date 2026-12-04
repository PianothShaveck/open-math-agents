import FinishBridge
import AllRowsAlternative

namespace A271775.Multiplicity

open A271775MultiplicityBits

theorem finite_odd_core_nonseeds : FiniteOddCoreNonseeds :=
  finite_from_mode_coverage allRows81 allRows231

theorem classify_written_complete (n : ℕ) :
    Nat.card (Written n) = 1 ↔ n = 0 ∨ n ∈ oddSeeds ∨
      ∃ k s : ℕ, s ∈ evenSeeds ∧ n = 16^k*s :=
  classify_written finite_odd_core_nonseeds n

#print axioms finite_odd_core_nonseeds
#print axioms classify_written_complete

end A271775.Multiplicity
