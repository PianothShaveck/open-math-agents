import FourPrimeShard97Trace04M630Part006
import FourPrimeShard97Trace04M630Part007
import FourPrimeShard97Trace04M630Part008

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_97_04M630_9 : Row :=
  ⟨⟨97,641,3,5,2,1,0⟩, ⟨94227,97000⟩⟩

theorem row_97_04M630_9_sound : (Obligation.concrete 8 5 row_97_04M630_9).Sound :=
  Obligation.concrete_step (next := [row_97_04M630_6, row_97_04M630_7, row_97_04M630_8])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_97_04M630_6_sound (allSound_cons row_97_04M630_7_sound (allSound_cons row_97_04M630_8_sound allSound_nil)))

end DivisorDecimalScreen.FourPrimeInterval
