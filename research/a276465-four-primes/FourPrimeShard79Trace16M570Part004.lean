import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_4 : Row :=
  ⟨⟨79,593,8,4,2,1,0⟩, ⟨92610,100000⟩⟩

theorem row_79_16M570_4_sound : (Obligation.concrete 8 5 row_79_16M570_4).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
