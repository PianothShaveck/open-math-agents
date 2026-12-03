import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_1 : Row :=
  ⟨⟨89,211,7,3,2,2,0⟩, ⟨91581,92610⟩⟩

theorem row_89_07M210_1_sound : (Obligation.concrete 8 5 row_89_07M210_1).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
