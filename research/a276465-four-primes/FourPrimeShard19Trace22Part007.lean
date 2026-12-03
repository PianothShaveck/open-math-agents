import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_7 : Row :=
  ⟨⟨19,73,7,4,2,1,0⟩, ⟨96579,96957⟩⟩

theorem row_19_22_7_sound : (Obligation.concrete 8 5 row_19_22_7).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
