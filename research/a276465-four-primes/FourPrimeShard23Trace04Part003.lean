import FourPrimeShard23Trace04Part002

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_23_4_3 : Row :=
  ⟨⟨23,47,5,4,1,2,0⟩, ⟨9000,9261⟩⟩

theorem row_23_4_3_sound : (Obligation.concrete 9 4 row_23_4_3).Sound :=
  Obligation.concrete_step (next := [row_23_4_2])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_23_4_2_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
