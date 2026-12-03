import FourPrimeShard79Trace16M770Part004

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M770_5 : Row :=
  ⟨⟨79,823,6,3,2,1,0⟩, ⟨9000,9261⟩⟩

theorem row_79_16M770_5_sound : (Obligation.concrete 9 4 row_79_16M770_5).Sound :=
  Obligation.concrete_step (next := [row_79_16M770_4])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M770_4_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
