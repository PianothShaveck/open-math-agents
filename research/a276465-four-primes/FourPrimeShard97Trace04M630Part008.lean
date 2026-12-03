import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_97_04M630_8 : Row :=
  ⟨⟨97,641,3,7,2,2,0⟩, ⟨942270,970000⟩⟩

theorem row_97_04M630_8_sound : (Obligation.concrete 7 6 row_97_04M630_8).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
