import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_23_4_4 : Row :=
  ⟨⟨23,47,5,4,1,2,0⟩, ⟨9729,9870⟩⟩

theorem row_23_4_4_sound : (Obligation.concrete 9 4 row_23_4_4).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
