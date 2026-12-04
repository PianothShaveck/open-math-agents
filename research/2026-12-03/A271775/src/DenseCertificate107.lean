import TightDenseSuffix107
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_120_0 : IntervalCovered 231 120 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 120 < 231) (by decide))
    (tightRange_sound (by decide : 120 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_120_0)

theorem denseCheck231_123_0 : IntervalCovered 231 123 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 123 < 231) (by decide))
    (tightRange_sound (by decide : 123 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_123_0)

theorem denseCheck231_130_0 : IntervalCovered 231 130 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 130 < 231) (by decide))
    (tightRange_sound (by decide : 130 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_130_0)

theorem denseCheck231_138_0 : IntervalCovered 231 138 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 138 < 231) (by decide))
    (tightRange_sound (by decide : 138 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_138_0)

end A271775MultiplicityBits
