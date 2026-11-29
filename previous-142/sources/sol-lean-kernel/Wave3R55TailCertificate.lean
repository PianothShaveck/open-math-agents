module

public import Wave3R55TailCertificateData
import Wave3R55TailCertificatePart1
import Wave3R55TailCertificatePart2
import Wave3R55TailCertificatePart3
import Wave3R55TailCertificatePart4
import Wave3R55TailCertificatePart5
import Wave3R55TailCertificatePart6

@[expose] public section

/-! Generated RUP certificate. Regenerate with `generate-rup.py`. -/

namespace Erdos142Kernel.Wave3R55TailCertificate

open Std.Sat Rup

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem unsat (cnf : CNF Nat) (h : cnf.clauses.size = 1474)
    (matching : Rup.inputsMatch database cnf) : cnf.Unsat := by
  apply Rup.refute (db := database) (idx := 10438) (by decide +kernel)
  intro env sat
  have pref0 : PrefixSat database env 1474 := by
    rw [← h]
    exact Rup.inputs_of_cnf matching sat
  have pref1 := through3174 pref0
  have pref2 := through4874 pref1
  have pref3 := through6574 pref2
  have pref4 := through8274 pref3
  have pref5 := through9974 pref4
  have pref6 := through10439 pref5
  exact pref6

end Erdos142Kernel.Wave3R55TailCertificate
