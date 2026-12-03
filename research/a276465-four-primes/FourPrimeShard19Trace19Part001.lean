import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_19_1 : Row :=
  ⟨⟨19,43,7,2,2,2,0⟩, ⟨9310,9747⟩⟩

theorem row_19_19_1_sound : (Obligation.concrete 9 4 row_19_19_1).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
