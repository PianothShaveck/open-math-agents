import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_12 : Row :=
  ⟨⟨19,73,10,5,2,1,0⟩, ⟨97090,97470⟩⟩

theorem row_19_22_12_sound : (Obligation.concrete 8 5 row_19_22_12).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
