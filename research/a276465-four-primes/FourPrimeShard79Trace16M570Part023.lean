import FourPrimeShard79Trace16M570Part000
import FourPrimeShard79Trace16M570Part001
import FourPrimeShard79Trace16M570Part003
import FourPrimeShard79Trace16M570Part022

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_23 : Row :=
  ⟨⟨79,593,6,3,1,1,0⟩, ⟨900,1000⟩⟩

theorem row_79_16M570_23_sound : (Obligation.concrete 10 3 row_79_16M570_23).Sound :=
  Obligation.concrete_step (next := [row_79_16M570_0, row_79_16M570_1, row_79_16M570_3, row_79_16M570_22])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M570_0_sound (allSound_cons row_79_16M570_1_sound (allSound_cons row_79_16M570_3_sound (allSound_cons row_79_16M570_22_sound allSound_nil))))

end DivisorDecimalScreen.FourPrimeInterval
