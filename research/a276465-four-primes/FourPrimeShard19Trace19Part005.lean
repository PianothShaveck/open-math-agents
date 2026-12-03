import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_19_5 : Row :=
  ⟨⟨19,43,10,2,3,3,0⟩, ⟨96957,97470⟩⟩

theorem row_19_19_5_sound : (Obligation.concrete 8 5 row_19_19_5).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
