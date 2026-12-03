import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_11 : Row :=
  ⟨⟨79,593,11,6,2,1,0⟩, ⟨926100,940653⟩⟩

theorem row_79_16M570_11_sound : (Obligation.concrete 7 6 row_79_16M570_11).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
