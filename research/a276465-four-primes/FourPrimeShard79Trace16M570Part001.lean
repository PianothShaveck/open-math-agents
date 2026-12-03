import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_1 : Row :=
  ⟨⟨79,593,7,3,2,1,0⟩, ⟨9000,9261⟩⟩

theorem row_79_16M570_1_sound : (Obligation.concrete 9 4 row_79_16M570_1).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
