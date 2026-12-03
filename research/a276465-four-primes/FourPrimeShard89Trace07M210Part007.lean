import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_7 : Row :=
  ⟨⟨89,211,9,5,2,1,0⟩, ⟨930510,964467⟩⟩

theorem row_89_07M210_7_sound : (Obligation.concrete 7 6 row_89_07M210_7).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
