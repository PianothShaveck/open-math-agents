import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M770_2 : Row :=
  ⟨⟨79,823,6,3,1,1,0⟩, ⟨9261,10000⟩⟩

theorem row_79_16M770_2_sound : (Obligation.concrete 9 4 row_79_16M770_2).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
