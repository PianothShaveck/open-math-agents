import FourPrimeShard89Trace07M310Part002
import FourPrimeShard89Trace07M310Part009

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M310_10 : Row :=
  ⟨⟨89,311,6,3,1,1,0⟩, ⟨933,1000⟩⟩

theorem row_89_07M310_10_sound : (Obligation.concrete 10 3 row_89_07M310_10).Sound :=
  Obligation.concrete_step (next := [row_89_07M310_2, row_89_07M310_9])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M310_2_sound (allSound_cons row_89_07M310_9_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval
