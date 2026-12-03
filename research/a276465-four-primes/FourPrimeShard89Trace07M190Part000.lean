import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M190_0 : Row :=
  ⟨⟨89,191,6,5,1,1,0⟩, ⟨91581,92610⟩⟩

theorem row_89_07M190_0_sound : (Obligation.concrete 8 5 row_89_07M190_0).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
