import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_5 : Row :=
  ⟨⟨79,593,10,5,3,2,0⟩, ⟨940653,964467⟩⟩

theorem row_79_16M570_5_sound : (Obligation.concrete 7 6 row_79_16M570_5).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
