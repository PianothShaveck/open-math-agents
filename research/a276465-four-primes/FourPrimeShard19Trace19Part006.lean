import FourPrimeShard19Trace19Part004
import FourPrimeShard19Trace19Part005

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_19_6 : Row :=
  ⟨⟨19,43,8,2,3,2,0⟩, ⟨9310,9747⟩⟩

theorem row_19_19_6_sound : (Obligation.concrete 9 4 row_19_19_6).Sound :=
  Obligation.concrete_step (next := [row_19_19_4, row_19_19_5])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_19_19_4_sound (allSound_cons row_19_19_5_sound allSound_nil))

end DivisorDecimalScreen.FourPrimeInterval
