import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M770_3 : Row :=
  ⟨⟨79,823,6,3,3,2,0⟩, ⟨917427,926100⟩⟩

theorem row_79_16M770_3_sound : (Obligation.concrete 7 6 row_79_16M770_3).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
