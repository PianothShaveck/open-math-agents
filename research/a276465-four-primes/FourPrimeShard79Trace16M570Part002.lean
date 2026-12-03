import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_2 : Row :=
  ⟨⟨79,593,9,3,1,1,0⟩, ⟨90000,92610⟩⟩

theorem row_79_16M570_2_sound : (Obligation.concrete 8 5 row_79_16M570_2).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
