module

public import Wave4R10B8Part1
public import Wave4R10B8Part2

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave4R10B8

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = 35)
    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by
  apply Rup.refute (db := database) (idx := 45) (by decide +kernel)
  intro env sat
  have pref0 : PrefixSat database env 35 := by
    rw [← h]
    exact Rup.inputs_of_cnf matching sat
  have pref1 := through43 pref0
  have pref2 := through46 pref1
  exact pref2

end Erdos142Kernel.Wave4R10B8

#print axioms Erdos142Kernel.Wave4R10B8.unsat
