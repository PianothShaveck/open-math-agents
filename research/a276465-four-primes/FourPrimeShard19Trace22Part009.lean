import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_9 : Row :=
  ⟨⟨19,73,7,4,3,2,0⟩, ⟨9747,10000⟩⟩

theorem row_19_22_9_sound : (Obligation.concrete 9 4 row_19_22_9).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
