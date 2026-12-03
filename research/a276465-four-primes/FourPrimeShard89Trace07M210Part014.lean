import FourPrimeShard89Trace07M210Part006
import FourPrimeShard89Trace07M210Part008
import FourPrimeShard89Trace07M210Part009
import FourPrimeShard89Trace07M210Part013

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_89_07M210_14 : Row :=
  ⟨⟨89,211,8,4,2,1,0⟩, ⟨9261,10000⟩⟩

theorem row_89_07M210_14_sound : (Obligation.concrete 9 4 row_89_07M210_14).Sound :=
  Obligation.concrete_step (next := [row_89_07M210_6, row_89_07M210_8, row_89_07M210_9, row_89_07M210_13])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_89_07M210_6_sound (allSound_cons row_89_07M210_8_sound (allSound_cons row_89_07M210_9_sound (allSound_cons row_89_07M210_13_sound allSound_nil))))

end DivisorDecimalScreen.FourPrimeInterval
