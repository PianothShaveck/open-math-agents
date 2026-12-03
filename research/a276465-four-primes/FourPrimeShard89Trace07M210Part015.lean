import FourPrimeShard89Trace07M210Part000
import FourPrimeShard89Trace07M210Part002
import FourPrimeShard89Trace07M210Part005
import FourPrimeShard89Trace07M210Part014

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_15 : Row :=
  ⟨⟨89,211,6,3,1,1,0⟩, ⟨900,1000⟩⟩

theorem row_89_07M210_15_sound : (Obligation.concrete 10 3 row_89_07M210_15).Sound :=
  Obligation.concrete_step (next := [row_89_07M210_0, row_89_07M210_2, row_89_07M210_5, row_89_07M210_14])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M210_0_sound (allSound_cons row_89_07M210_2_sound (allSound_cons row_89_07M210_5_sound (allSound_cons row_89_07M210_14_sound allSound_nil))))

end DivisorDecimalScreen.FourPrimeInterval
