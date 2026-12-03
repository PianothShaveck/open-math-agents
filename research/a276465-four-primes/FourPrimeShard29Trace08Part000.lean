import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_29_8_0 : Row :=
  ⟨⟨29,43,9,2,1,2,0⟩, ⟨90000,90300⟩⟩

theorem row_29_8_0_sound : (Obligation.concrete 8 5 row_29_8_0).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
