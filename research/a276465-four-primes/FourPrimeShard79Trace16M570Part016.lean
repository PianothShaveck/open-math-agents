import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_16 : Row :=
  ⟨⟨79,593,12,6,2,2,0⟩, ⟨964467,983787⟩⟩

theorem row_79_16M570_16_sound : (Obligation.concrete 7 6 row_79_16M570_16).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
