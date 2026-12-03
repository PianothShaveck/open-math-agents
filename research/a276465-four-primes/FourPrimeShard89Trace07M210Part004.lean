import FourPrimeShard89Trace07M210Part003

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_4 : Row :=
  ⟨⟨89,211,8,3,1,2,0⟩, ⟨91581,92610⟩⟩

theorem row_89_07M210_4_sound : (Obligation.concrete 8 5 row_89_07M210_4).Sound :=
  Obligation.concrete_step (next := [row_89_07M210_3])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M210_3_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
