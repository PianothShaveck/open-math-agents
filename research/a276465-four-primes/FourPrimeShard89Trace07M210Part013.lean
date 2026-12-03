import FourPrimeShard89Trace07M210Part010
import FourPrimeShard89Trace07M210Part011
import FourPrimeShard89Trace07M210Part012

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_13 : Row :=
  ⟨⟨89,211,10,5,2,2,0⟩, ⟨93051,100000⟩⟩

theorem row_89_07M210_13_sound : (Obligation.concrete 8 5 row_89_07M210_13).Sound :=
  Obligation.concrete_step (next := [row_89_07M210_10, row_89_07M210_11, row_89_07M210_12])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M210_10_sound (allSound_cons row_89_07M210_11_sound (allSound_cons row_89_07M210_12_sound allSound_nil)))

end DivisorDecimalScreen.FourPrimeInterval
