import TightDenseSuffix131
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_17_3932160 : IntervalCovered 81 17 3932160 4118787 :=
  tightRange_sound (by decide : 17 < 81) pairSound81 (lo := 3932160) (len := 186627) tightSuffix81_17_3932160

theorem denseCheck81_44_1310720 : IntervalCovered 81 44 1310720 1495970 :=
  tightRange_sound (by decide : 44 < 81) pairSound81 (lo := 1310720) (len := 185250) tightSuffix81_44_1310720

theorem denseCheck231_0_0 : IntervalCovered 231 0 0 174847 :=
  joinCoverage (dense_projection (n := 69264) (by decide : 0 < 231) (by decide))
    (tightRange_sound (by decide : 0 < 231) pairSound231 (lo := 69264) (len := 105583) tightSuffix231_0_0)

theorem denseCheck231_189_0 : IntervalCovered 231 189 0 174846 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 189 < 231) (by decide))
    (tightRange_sound (by decide : 189 < 231) pairSound231 (lo := 69263) (len := 105583) tightSuffix231_189_0)

end A271775MultiplicityBits
