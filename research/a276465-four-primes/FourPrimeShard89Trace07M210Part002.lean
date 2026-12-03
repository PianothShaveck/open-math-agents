import FourPrimeShard89Trace07M210Part001

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_2 : Row :=
  ⟨⟨89,211,7,3,2,1,0⟩, ⟨9000,9261⟩⟩

theorem row_89_07M210_2_sound : (Obligation.concrete 9 4 row_89_07M210_2).Sound :=
  Obligation.concrete_step (next := [row_89_07M210_1])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M210_1_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
