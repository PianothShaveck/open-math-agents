import FourPrimeShard19Trace22Part004

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_5 : Row :=
  ⟨⟨19,73,7,3,3,1,0⟩, ⟨9709,9747⟩⟩

theorem row_19_22_5_sound : (Obligation.concrete 9 4 row_19_22_5).Sound :=
  Obligation.concrete_step (next := [row_19_22_4])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_19_22_4_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
