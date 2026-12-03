import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_0 : Row :=
  ⟨⟨19,73,6,3,2,2,0⟩, ⟨97470,100000⟩⟩

theorem row_19_22_0_sound : (Obligation.concrete 8 5 row_19_22_0).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
