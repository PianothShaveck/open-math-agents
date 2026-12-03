import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_23_4_0 : Row :=
  ⟨⟨23,47,5,3,1,1,0⟩, ⟨9000,9261⟩⟩

theorem row_23_4_0_sound : (Obligation.concrete 9 4 row_23_4_0).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
