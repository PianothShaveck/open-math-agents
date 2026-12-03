import FourPrimeShard97Trace04M630Part002
import FourPrimeShard97Trace04M630Part005
import FourPrimeShard97Trace04M630Part010

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_97_04M630_11 : Row :=
  ⟨⟨97,641,3,3,1,1,0⟩, ⟨900,970⟩⟩

theorem row_97_04M630_11_sound : (Obligation.concrete 10 3 row_97_04M630_11).Sound :=
  Obligation.concrete_step (next := [row_97_04M630_2, row_97_04M630_5, row_97_04M630_10])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_97_04M630_2_sound (allSound_cons row_97_04M630_5_sound (allSound_cons row_97_04M630_10_sound allSound_nil)))

end DivisorDecimalScreen.FourPrimeInterval
