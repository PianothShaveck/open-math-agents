import FourPrimeShard19Trace22Part000

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_1 : Row :=
  ⟨⟨19,73,6,3,2,2,0⟩, ⟨9747,10000⟩⟩

theorem row_19_22_1_sound : (Obligation.concrete 9 4 row_19_22_1).Sound :=
  Obligation.concrete_step (next := [row_19_22_0])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_19_22_0_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
