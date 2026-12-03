import FourPrimeShard89Trace07M310Part005

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M310_6 : Row :=
  ⟨⟨89,311,9,4,2,2,0⟩, ⟨93300,96721⟩⟩

theorem row_89_07M310_6_sound : (Obligation.concrete 8 5 row_89_07M310_6).Sound :=
  Obligation.concrete_step (next := [row_89_07M310_5])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M310_5_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
