import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_2 : Row :=
  ⟨⟨19,73,6,3,3,1,0⟩, ⟨9747,10000⟩⟩

theorem row_19_22_2_sound : (Obligation.concrete 9 4 row_19_22_2).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
