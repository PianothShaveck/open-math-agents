import FourPrimeShard23Trace05Part000
import FourPrimeShard23Trace05Part001
import FourPrimeShard23Trace05Part002

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_23_5_3 : Row :=
  ⟨⟨23,37,6,4,2,2,0⟩, ⟨9990,10000⟩⟩

theorem row_23_5_3_sound : (Obligation.concrete 9 4 row_23_5_3).Sound :=
  Obligation.concrete_step (next := [row_23_5_0, row_23_5_1, row_23_5_2])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_23_5_0_sound (allSound_cons row_23_5_1_sound (allSound_cons row_23_5_2_sound allSound_nil)))

end DivisorDecimalScreen.FourPrimeInterval
