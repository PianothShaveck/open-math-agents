import FourPrimeShard97Trace04M630Part001

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_97_04M630_2 : Row :=
  ⟨⟨97,641,3,4,1,1,0⟩, ⟨9000,9261⟩⟩

theorem row_97_04M630_2_sound : (Obligation.concrete 9 4 row_97_04M630_2).Sound :=
  Obligation.concrete_step (next := [row_97_04M630_1])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_97_04M630_1_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
