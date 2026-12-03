import FourPrimeShard19Trace19Part000
import FourPrimeShard19Trace19Part001
import FourPrimeShard19Trace19Part003
import FourPrimeShard19Trace19Part006

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_19_7 : Row :=
  ⟨⟨19,43,6,2,2,1,0⟩, ⟨931,1000⟩⟩

theorem row_19_19_7_sound : (Obligation.concrete 10 3 row_19_19_7).Sound :=
  Obligation.concrete_step (next := [row_19_19_0, row_19_19_1, row_19_19_3, row_19_19_6])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_19_19_0_sound (allSound_cons row_19_19_1_sound (allSound_cons row_19_19_3_sound (allSound_cons row_19_19_6_sound allSound_nil))))

end DivisorDecimalScreen.FourPrimeInterval
