import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_97_04M630_1 : Row :=
  ⟨⟨97,641,3,4,1,1,0⟩, ⟨90000,92610⟩⟩

theorem row_97_04M630_1_sound : (Obligation.concrete 8 5 row_97_04M630_1).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
