import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_19_4 : Row :=
  ⟨⟨19,43,8,2,3,3,0⟩, ⟨93100,94041⟩⟩

theorem row_19_19_4_sound : (Obligation.concrete 8 5 row_19_19_4).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
