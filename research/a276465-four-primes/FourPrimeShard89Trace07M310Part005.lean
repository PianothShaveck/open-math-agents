import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M310_5 : Row :=
  ⟨⟨89,311,9,4,3,2,0⟩, ⟨933000,960057⟩⟩

theorem row_89_07M310_5_sound : (Obligation.concrete 7 6 row_89_07M310_5).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
