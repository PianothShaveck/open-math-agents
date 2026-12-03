import FourPrimeShard19Trace22Part007

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_8 : Row :=
  ⟨⟨19,73,7,4,2,1,0⟩, ⟨9310,9709⟩⟩

theorem row_19_22_8_sound : (Obligation.concrete 9 4 row_19_22_8).Sound :=
  Obligation.concrete_step (next := [row_19_22_7])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_19_22_7_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
