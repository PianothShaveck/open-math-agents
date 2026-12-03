import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_16 : Row :=
  ⟨⟨19,73,9,4,3,1,0⟩, ⟨93100,96579⟩⟩

theorem row_19_22_16_sound : (Obligation.concrete 8 5 row_19_22_16).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
