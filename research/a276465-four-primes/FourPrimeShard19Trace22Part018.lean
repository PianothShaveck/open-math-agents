import FourPrimeShard19Trace22Part001
import FourPrimeShard19Trace22Part002
import FourPrimeShard19Trace22Part003
import FourPrimeShard19Trace22Part005
import FourPrimeShard19Trace22Part006
import FourPrimeShard19Trace22Part008
import FourPrimeShard19Trace22Part009
import FourPrimeShard19Trace22Part010
import FourPrimeShard19Trace22Part013
import FourPrimeShard19Trace22Part015
import FourPrimeShard19Trace22Part017

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def row_19_22_18 : Row :=
  ⟨⟨19,73,6,3,2,1,0⟩, ⟨931,1000⟩⟩

theorem row_19_22_18_sound : (Obligation.concrete 10 3 row_19_22_18).Sound :=
  Obligation.concrete_step (next := [row_19_22_1, row_19_22_2, row_19_22_3, row_19_22_5, row_19_22_6, row_19_22_8, row_19_22_9, row_19_22_10, row_19_22_13, row_19_22_15, row_19_22_17])
    (by decide +kernel) (by decide +kernel) (allSound_cons row_19_22_1_sound (allSound_cons row_19_22_2_sound (allSound_cons row_19_22_3_sound (allSound_cons row_19_22_5_sound (allSound_cons row_19_22_6_sound (allSound_cons row_19_22_8_sound (allSound_cons row_19_22_9_sound (allSound_cons row_19_22_10_sound (allSound_cons row_19_22_13_sound (allSound_cons row_19_22_15_sound (allSound_cons row_19_22_17_sound allSound_nil)))))))))))

end DivisorDecimalScreen.FourPrimeInterval
