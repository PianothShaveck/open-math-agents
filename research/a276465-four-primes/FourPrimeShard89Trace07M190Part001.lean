import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M190_1 : Row :=
  ⟨⟨89,191,6,6,1,2,0⟩, ⟨900000,915810⟩⟩

theorem row_89_07M190_1_sound : (Obligation.concrete 7 6 row_89_07M190_1).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
