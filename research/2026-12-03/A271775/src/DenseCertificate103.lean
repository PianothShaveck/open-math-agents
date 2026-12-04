import TightDenseSuffix103
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_18_0 : IntervalCovered 231 18 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 18 < 231) (by decide))
    (tightRange_sound (by decide : 18 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_18_0)

theorem denseCheck231_21_0 : IntervalCovered 231 21 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 21 < 231) (by decide))
    (tightRange_sound (by decide : 21 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_21_0)

theorem denseCheck231_30_0 : IntervalCovered 231 30 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 30 < 231) (by decide))
    (tightRange_sound (by decide : 30 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_30_0)

theorem denseCheck231_33_0 : IntervalCovered 231 33 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 33 < 231) (by decide))
    (tightRange_sound (by decide : 33 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_33_0)

end A271775MultiplicityBits
