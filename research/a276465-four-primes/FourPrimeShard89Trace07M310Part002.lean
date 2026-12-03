import FourPrimeShard89Trace07M310Part000
import FourPrimeShard89Trace07M310Part001

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M310_2 : Row :=
  ⟨⟨89,311,7,3,1,1,0⟩, ⟨9330,10000⟩⟩

theorem row_89_07M310_2_sound : (Obligation.concrete 9 4 row_89_07M310_2).Sound :=
  Obligation.concrete_step (next := [row_89_07M310_0, row_89_07M310_1])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M310_0_sound (allSound_cons row_89_07M310_1_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval
