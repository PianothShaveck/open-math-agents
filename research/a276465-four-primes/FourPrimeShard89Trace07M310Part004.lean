import FourPrimeShard89Trace07M310Part003

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M310_4 : Row :=
  ⟨⟨89,311,9,4,2,1,0⟩, ⟨93300,100000⟩⟩

theorem row_89_07M310_4_sound : (Obligation.concrete 8 5 row_89_07M310_4).Sound :=
  Obligation.concrete_step (next := [row_89_07M310_3])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M310_3_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
