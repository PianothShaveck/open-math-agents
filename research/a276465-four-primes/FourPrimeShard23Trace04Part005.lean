import FourPrimeShard23Trace04Part000
import FourPrimeShard23Trace04Part001
import FourPrimeShard23Trace04Part003
import FourPrimeShard23Trace04Part004

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_23_4_5 : Row :=
  ⟨⟨23,47,5,3,1,1,0⟩, ⟨900,987⟩⟩

theorem row_23_4_5_sound : (Obligation.concrete 10 3 row_23_4_5).Sound :=
  Obligation.concrete_step (next := [row_23_4_0, row_23_4_1, row_23_4_3, row_23_4_4])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_23_4_0_sound (allSound_cons row_23_4_1_sound (allSound_cons row_23_4_3_sound (allSound_cons row_23_4_4_sound allSound_nil))))

end DivisorDecimalScreen.FourPrimeInterval
