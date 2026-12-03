import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_9 : Row :=
  ⟨⟨89,211,9,5,2,2,0⟩, ⟨92610,93051⟩⟩

theorem row_89_07M210_9_sound : (Obligation.concrete 8 5 row_89_07M210_9).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
