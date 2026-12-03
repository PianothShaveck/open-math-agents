import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_19_2 : Row :=
  ⟨⟨19,43,7,2,3,1,0⟩, ⟨97470,100000⟩⟩

theorem row_19_19_2_sound : (Obligation.concrete 8 5 row_19_19_2).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
