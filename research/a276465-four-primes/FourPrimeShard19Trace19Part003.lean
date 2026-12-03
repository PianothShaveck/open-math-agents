import FourPrimeShard19Trace19Part002

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_19_3 : Row :=
  ⟨⟨19,43,7,2,3,1,0⟩, ⟨9747,10000⟩⟩

theorem row_19_19_3_sound : (Obligation.concrete 9 4 row_19_19_3).Sound :=
  Obligation.concrete_step (next := [row_19_19_2])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_19_19_2_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
