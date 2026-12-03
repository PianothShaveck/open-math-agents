import FourPrimeShard19Trace22Part016

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_17 : Row :=
  ⟨⟨19,73,8,4,3,1,0⟩, ⟨9310,9709⟩⟩

theorem row_19_22_17_sound : (Obligation.concrete 9 4 row_19_22_17).Sound :=
  Obligation.concrete_step (next := [row_19_22_16])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_19_22_16_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
