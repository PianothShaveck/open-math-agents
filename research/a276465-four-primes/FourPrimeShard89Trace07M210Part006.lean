import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_6 : Row :=
  ⟨⟨89,211,8,4,2,2,0⟩, ⟨93051,100000⟩⟩

theorem row_89_07M210_6_sound : (Obligation.concrete 8 5 row_89_07M210_6).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
