import FourPrimeTailStep

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_97_04M630_0 : Row :=
  ⟨⟨97,631,3,3,1,1,0⟩, ⟨900,970⟩⟩

theorem row_97_04M630_0_sound : (Obligation.concrete 10 3 row_97_04M630_0).Sound :=
  Obligation.concrete_step (next := [])
    (by decide +kernel) (by decide +kernel) allSound_nil

end DivisorDecimalScreen.FourPrimeInterval
