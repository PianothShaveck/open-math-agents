import FourPrimeShard29Trace08Part000

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_29_8_1 : Row :=
  ⟨⟨29,43,8,2,1,2,0⟩, ⟨9000,9030⟩⟩

theorem row_29_8_1_sound : (Obligation.concrete 9 4 row_29_8_1).Sound :=
  Obligation.concrete_step (next := [row_29_8_0])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_29_8_0_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
