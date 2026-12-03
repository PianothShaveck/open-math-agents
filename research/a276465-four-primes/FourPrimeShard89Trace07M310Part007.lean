import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M310_7 : Row :=
  ⟨⟨89,311,12,4,2,2,0⟩, ⟨967210,1000000⟩⟩

theorem row_89_07M310_7_sound : (Obligation.concrete 7 6 row_89_07M310_7).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
