import FourPrimeShard79Trace16M570Part002

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_79_16M570_3 : Row :=
  ⟨⟨79,593,8,3,1,1,0⟩, ⟨9000,9261⟩⟩

theorem row_79_16M570_3_sound : (Obligation.concrete 9 4 row_79_16M570_3).Sound :=
  Obligation.concrete_step (next := [row_79_16M570_2])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_79_16M570_2_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
