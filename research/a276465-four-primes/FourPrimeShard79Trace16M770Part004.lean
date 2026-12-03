import FourPrimeShard79Trace16M770Part003

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M770_4 : Row :=
  ⟨⟨79,823,6,3,2,1,0⟩, ⟨90000,92610⟩⟩

theorem row_79_16M770_4_sound : (Obligation.concrete 8 5 row_79_16M770_4).Sound :=
  Obligation.concrete_step (next := [row_79_16M770_3])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M770_3_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
