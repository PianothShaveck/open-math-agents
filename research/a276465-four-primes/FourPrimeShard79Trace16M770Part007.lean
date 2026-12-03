import FourPrimeShard79Trace16M770Part002
import FourPrimeShard79Trace16M770Part005
import FourPrimeShard79Trace16M770Part006

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M770_7 : Row :=
  ⟨⟨79,823,6,3,1,1,0⟩, ⟨900,1000⟩⟩

theorem row_79_16M770_7_sound : (Obligation.concrete 10 3 row_79_16M770_7).Sound :=
  Obligation.concrete_step (next := [row_79_16M770_2, row_79_16M770_5, row_79_16M770_6])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M770_2_sound (allSound_cons row_79_16M770_5_sound (allSound_cons row_79_16M770_6_sound allSound_nil)))

end DivisorDecimalScreen.FourPrimeInterval
