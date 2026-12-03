import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M710_1 : Row :=
  ⟨⟨79,733,6,7,3,2,0⟩, ⟨969759,1000000⟩⟩

theorem row_79_16M710_1_sound : (Obligation.concrete 7 6 row_79_16M710_1).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
