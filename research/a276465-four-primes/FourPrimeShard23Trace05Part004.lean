import FourPrimeShard23Trace05Part003

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_23_5_4 : Row :=
  ⟨⟨23,37,6,3,2,1,0⟩, ⟨999,1000⟩⟩

theorem row_23_5_4_sound : (Obligation.concrete 10 3 row_23_5_4).Sound :=
  Obligation.concrete_step (next := [row_23_5_3])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_23_5_3_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
