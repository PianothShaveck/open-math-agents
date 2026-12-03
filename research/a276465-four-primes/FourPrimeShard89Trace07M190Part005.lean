import FourPrimeShard89Trace07M190Part003
import FourPrimeShard89Trace07M190Part004

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M190_5 : Row :=
  ⟨⟨89,191,6,3,1,1,0⟩, ⟨900,1000⟩⟩

theorem row_89_07M190_5_sound : (Obligation.concrete 10 3 row_89_07M190_5).Sound :=
  Obligation.concrete_step (next := [row_89_07M190_3, row_89_07M190_4])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M190_3_sound (allSound_cons row_89_07M190_4_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval
