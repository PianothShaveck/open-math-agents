import FourPrimeShard79Trace16M710Part001

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M710_2 : Row :=
  ⟨⟨79,733,6,5,2,1,0⟩, ⟨92610,100000⟩⟩

theorem row_79_16M710_2_sound : (Obligation.concrete 8 5 row_79_16M710_2).Sound :=
  Obligation.concrete_step (next := [row_79_16M710_1])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M710_1_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
