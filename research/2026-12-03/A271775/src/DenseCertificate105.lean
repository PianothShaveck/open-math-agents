import TightDenseSuffix105
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_72_0 : IntervalCovered 231 72 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 72 < 231) (by decide))
    (tightRange_sound (by decide : 72 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_72_0)

theorem denseCheck231_75_0 : IntervalCovered 231 75 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 75 < 231) (by decide))
    (tightRange_sound (by decide : 75 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_75_0)

theorem denseCheck231_81_0 : IntervalCovered 231 81 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 81 < 231) (by decide))
    (tightRange_sound (by decide : 81 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_81_0)

theorem denseCheck231_84_0 : IntervalCovered 231 84 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 84 < 231) (by decide))
    (tightRange_sound (by decide : 84 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_84_0)

end A271775MultiplicityBits
