import FourPrimeShard89Trace07M310Part004
import FourPrimeShard89Trace07M310Part006
import FourPrimeShard89Trace07M310Part008

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M310_9 : Row :=
  ⟨⟨89,311,8,4,2,1,0⟩, ⟨9330,10000⟩⟩

theorem row_89_07M310_9_sound : (Obligation.concrete 9 4 row_89_07M310_9).Sound :=
  Obligation.concrete_step (next := [row_89_07M310_4, row_89_07M310_6, row_89_07M310_8])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M310_4_sound (allSound_cons row_89_07M310_6_sound (allSound_cons row_89_07M310_8_sound allSound_nil)))

end DivisorDecimalScreen.FourPrimeInterval
