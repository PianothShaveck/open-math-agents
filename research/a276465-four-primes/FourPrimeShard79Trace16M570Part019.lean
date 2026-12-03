import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_19 : Row :=
  ⟨⟨79,593,12,7,2,2,0⟩, ⟨983787,1000000⟩⟩

theorem row_79_16M570_19_sound : (Obligation.concrete 7 6 row_79_16M570_19).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
