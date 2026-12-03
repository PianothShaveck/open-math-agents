import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_6 : Row :=
  ⟨⟨19,73,7,3,3,2,0⟩, ⟨9310,9709⟩⟩

theorem row_19_22_6_sound : (Obligation.concrete 9 4 row_19_22_6).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
