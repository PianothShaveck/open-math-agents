import FourPrimeShard79Trace16M770Part000

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M770_1 : Row :=
  ⟨⟨79,773,6,3,1,1,0⟩, ⟨900,1000⟩⟩

theorem row_79_16M770_1_sound : (Obligation.concrete 10 3 row_79_16M770_1).Sound :=
  Obligation.concrete_step (next := [row_79_16M770_0])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M770_0_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
