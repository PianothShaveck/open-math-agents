import FourPrimeShard89Trace07M190Part000
import FourPrimeShard89Trace07M190Part002

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M190_3 : Row :=
  ⟨⟨89,191,6,4,1,1,0⟩, ⟨9000,9261⟩⟩

theorem row_89_07M190_3_sound : (Obligation.concrete 9 4 row_89_07M190_3).Sound :=
  Obligation.concrete_step (next := [row_89_07M190_0, row_89_07M190_2])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M190_0_sound (allSound_cons row_89_07M190_2_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval
