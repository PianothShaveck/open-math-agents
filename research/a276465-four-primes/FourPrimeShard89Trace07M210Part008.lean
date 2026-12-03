import FourPrimeShard89Trace07M210Part007

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_8 : Row :=
  ⟨⟨89,211,9,5,2,1,0⟩, ⟨93051,100000⟩⟩

theorem row_89_07M210_8_sound : (Obligation.concrete 8 5 row_89_07M210_8).Sound :=
  Obligation.concrete_step (next := [row_89_07M210_7])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M210_7_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
