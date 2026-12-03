import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_12 : Row :=
  ⟨⟨89,211,11,7,3,2,0⟩, ⟨930510,934941⟩⟩

theorem row_89_07M210_12_sound : (Obligation.concrete 7 6 row_89_07M210_12).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
