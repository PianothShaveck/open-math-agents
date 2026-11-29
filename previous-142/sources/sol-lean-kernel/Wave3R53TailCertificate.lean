module

public import Wave3R53TailCertificateData
import Wave3R53TailCertificatePart1
import Wave3R53TailCertificatePart2
import Wave3R53TailCertificatePart3

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave3R53TailCertificate

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = 1364)
    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by
  apply Rup.refute (db := database) (idx := 6430) (by decide +kernel)
  intro env sat
  have pref0 : PrefixSat database env 1364 := by
    rw [← h]
    exact Rup.inputs_of_cnf matching sat
  have pref1 := through3064 pref0
  have pref2 := through4764 pref1
  have pref3 := through6431 pref2
  exact pref3

end Erdos142Kernel.Wave3R53TailCertificate
