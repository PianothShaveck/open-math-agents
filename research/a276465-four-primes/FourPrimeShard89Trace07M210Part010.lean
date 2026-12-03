import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_10 : Row :=
  ⟨⟨89,211,10,5,2,2,0⟩, ⟨934941,964467⟩⟩

theorem row_89_07M210_10_sound : (Obligation.concrete 7 6 row_89_07M210_10).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
