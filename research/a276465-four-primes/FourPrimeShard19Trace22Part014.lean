import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_14 : Row :=
  ⟨⟨19,73,8,5,2,2,0⟩, ⟨93100,96579⟩⟩

theorem row_19_22_14_sound : (Obligation.concrete 8 5 row_19_22_14).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
