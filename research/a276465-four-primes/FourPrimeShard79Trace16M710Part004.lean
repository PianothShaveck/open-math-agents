import FourPrimeShard79Trace16M710Part000
import FourPrimeShard79Trace16M710Part003

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M710_4 : Row :=
  ⟨⟨79,733,6,3,1,1,0⟩, ⟨900,1000⟩⟩

theorem row_79_16M710_4_sound : (Obligation.concrete 10 3 row_79_16M710_4).Sound :=
  Obligation.concrete_step (next := [row_79_16M710_0, row_79_16M710_3])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M710_0_sound (allSound_cons row_79_16M710_3_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval
