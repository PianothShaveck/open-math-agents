import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_3 : Row :=
  ⟨⟨89,211,8,3,1,2,0⟩, ⟨915810,920171⟩⟩

theorem row_89_07M210_3_sound : (Obligation.concrete 7 6 row_89_07M210_3).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
