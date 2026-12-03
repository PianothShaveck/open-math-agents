import FourPrimeShard97Trace04M630Part009

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_97_04M630_10 : Row :=
  ⟨⟨97,641,3,4,2,1,0⟩, ⟨9409,9700⟩⟩

theorem row_97_04M630_10_sound : (Obligation.concrete 9 4 row_97_04M630_10).Sound :=
  Obligation.concrete_step (next := [row_97_04M630_9])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_97_04M630_9_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
