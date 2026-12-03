import FourPrimeShard79Trace16M570Part004
import FourPrimeShard79Trace16M570Part021

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_22 : Row :=
  ⟨⟨79,593,8,4,2,1,0⟩, ⟨9261,10000⟩⟩

theorem row_79_16M570_22_sound : (Obligation.concrete 9 4 row_79_16M570_22).Sound :=
  Obligation.concrete_step (next := [row_79_16M570_4, row_79_16M570_21])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M570_4_sound (allSound_cons row_79_16M570_21_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval
