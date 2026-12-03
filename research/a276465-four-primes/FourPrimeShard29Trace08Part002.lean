import FourPrimeShard29Trace08Part001

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_29_8_2 : Row :=
  ⟨⟨29,43,6,2,1,1,0⟩, ⟨900,903⟩⟩

theorem row_29_8_2_sound : (Obligation.concrete 10 3 row_29_8_2).Sound :=
  Obligation.concrete_step (next := [row_29_8_1])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_29_8_1_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
