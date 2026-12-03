import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M190_4 : Row :=
  ⟨⟨89,191,6,4,1,1,0⟩, ⟨9359,10000⟩⟩

theorem row_89_07M190_4_sound : (Obligation.concrete 9 4 row_89_07M190_4).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
