import FourPrimeShard19Trace22Part011
import FourPrimeShard19Trace22Part012

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_13 : Row :=
  ⟨⟨19,73,8,4,2,1,0⟩, ⟨9709,9747⟩⟩

theorem row_19_22_13_sound : (Obligation.concrete 9 4 row_19_22_13).Sound :=
  Obligation.concrete_step (next := [row_19_22_11, row_19_22_12])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_19_22_11_sound (allSound_cons row_19_22_12_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval
