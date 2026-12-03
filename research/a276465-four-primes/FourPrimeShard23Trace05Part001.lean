import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_23_5_1 : Row :=
  ⟨⟨23,37,6,5,2,2,0⟩, ⟨99900,99981⟩⟩

theorem row_23_5_1_sound : (Obligation.concrete 8 5 row_23_5_1).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
