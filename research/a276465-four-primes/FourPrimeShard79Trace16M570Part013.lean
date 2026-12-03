import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_13 : Row :=
  ⟨⟨79,593,11,7,2,1,0⟩, ⟨983787,1000000⟩⟩

theorem row_79_16M570_13_sound : (Obligation.concrete 7 6 row_79_16M570_13).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
