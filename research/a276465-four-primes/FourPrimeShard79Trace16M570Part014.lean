import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_14 : Row :=
  ⟨⟨79,593,12,5,3,2,0⟩, ⟨983787,1000000⟩⟩

theorem row_79_16M570_14_sound : (Obligation.concrete 7 6 row_79_16M570_14).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
