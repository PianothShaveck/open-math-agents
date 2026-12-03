import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_0 : Row :=
  ⟨⟨79,593,7,3,1,1,0⟩, ⟨9261,10000⟩⟩

theorem row_79_16M570_0_sound : (Obligation.concrete 9 4 row_79_16M570_0).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
