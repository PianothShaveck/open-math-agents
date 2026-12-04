import TightDenseSuffix104
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_39_0 : IntervalCovered 231 39 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 39 < 231) (by decide))
    (tightRange_sound (by decide : 39 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_39_0)

theorem denseCheck231_54_0 : IntervalCovered 231 54 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 54 < 231) (by decide))
    (tightRange_sound (by decide : 54 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_54_0)

theorem denseCheck231_61_0 : IntervalCovered 231 61 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 61 < 231) (by decide))
    (tightRange_sound (by decide : 61 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_61_0)

theorem denseCheck231_63_0 : IntervalCovered 231 63 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 63 < 231) (by decide))
    (tightRange_sound (by decide : 63 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_63_0)

end A271775MultiplicityBits
