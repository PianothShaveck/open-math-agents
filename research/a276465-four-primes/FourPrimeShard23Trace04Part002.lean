import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_23_4_2 : Row :=
  ⟨⟨23,47,5,4,1,2,0⟩, ⟨91287,92610⟩⟩

theorem row_23_4_2_sound : (Obligation.concrete 8 5 row_23_4_2).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
