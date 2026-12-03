import FourPrimeShard79Trace16M710Part002

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M710_3 : Row :=
  ⟨⟨79,733,6,4,2,1,0⟩, ⟨9261,10000⟩⟩

theorem row_79_16M710_3_sound : (Obligation.concrete 9 4 row_79_16M710_3).Sound :=
  Obligation.concrete_step (next := [row_79_16M710_2])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M710_2_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
