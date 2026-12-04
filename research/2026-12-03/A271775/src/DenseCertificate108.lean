import TightDenseSuffix108
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_141_0 : IntervalCovered 231 141 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 141 < 231) (by decide))
    (tightRange_sound (by decide : 141 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_141_0)

theorem denseCheck231_147_0 : IntervalCovered 231 147 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 147 < 231) (by decide))
    (tightRange_sound (by decide : 147 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_147_0)

theorem denseCheck231_153_0 : IntervalCovered 231 153 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 153 < 231) (by decide))
    (tightRange_sound (by decide : 153 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_153_0)

theorem denseCheck231_165_0 : IntervalCovered 231 165 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 165 < 231) (by decide))
    (tightRange_sound (by decide : 165 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_165_0)

end A271775MultiplicityBits
