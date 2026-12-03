import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_97_04M630_3 : Row :=
  ⟨⟨97,641,3,4,3,1,0⟩, ⟨912673,926100⟩⟩

theorem row_97_04M630_3_sound : (Obligation.concrete 7 6 row_97_04M630_3).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
