import FourPrimeShard89Trace07M190Part001

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M190_2 : Row :=
  ⟨⟨89,191,6,5,1,2,0⟩, ⟨90000,91581⟩⟩

theorem row_89_07M190_2_sound : (Obligation.concrete 8 5 row_89_07M190_2).Sound :=
  Obligation.concrete_step (next := [row_89_07M190_1])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M190_1_sound allSound_nil)

end DivisorDecimalScreen.FourPrimeInterval
