import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M310_0 : Row :=
  ⟨⟨89,311,7,3,1,1,0⟩, ⟨93300,100000⟩⟩

theorem row_89_07M310_0_sound : (Obligation.concrete 8 5 row_89_07M310_0).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
