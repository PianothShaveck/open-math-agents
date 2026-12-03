import FourPrimeShard89Trace07M310Part007

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M310_8 : Row :=
  ⟨⟨89,311,10,4,2,2,0⟩, ⟨96721,100000⟩⟩

theorem row_89_07M310_8_sound : (Obligation.concrete 8 5 row_89_07M310_8).Sound :=
  Obligation.concrete_step (next := [row_89_07M310_7])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M310_7_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
