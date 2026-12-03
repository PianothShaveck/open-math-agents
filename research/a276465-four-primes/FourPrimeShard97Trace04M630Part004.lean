import FourPrimeShard97Trace04M630Part003

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_97_04M630_4 : Row :=
  ⟨⟨97,641,3,4,2,1,0⟩, ⟨90000,92610⟩⟩

theorem row_97_04M630_4_sound : (Obligation.concrete 8 5 row_97_04M630_4).Sound :=
  Obligation.concrete_step (next := [row_97_04M630_3])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_97_04M630_3_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
