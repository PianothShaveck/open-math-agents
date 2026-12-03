import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_23_5_0 : Row :=
  ⟨⟨23,37,6,4,3,2,0⟩, ⟨99981,100000⟩⟩

theorem row_23_5_0_sound : (Obligation.concrete 8 5 row_23_5_0).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
