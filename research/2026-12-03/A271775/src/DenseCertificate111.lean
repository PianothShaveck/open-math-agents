import TightDenseSuffix111
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_222_0 : IntervalCovered 231 222 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 222 < 231) (by decide))
    (tightRange_sound (by decide : 222 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_222_0)

theorem denseCheck231_228_0 : IntervalCovered 231 228 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 228 < 231) (by decide))
    (tightRange_sound (by decide : 228 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_228_0)

theorem denseCheck231_229_0 : IntervalCovered 231 229 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 229 < 231) (by decide))
    (tightRange_sound (by decide : 229 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_229_0)

theorem denseCheck81_2_262144 : IntervalCovered 81 2 262144 524288 :=
  tightRange_sound (by decide : 2 < 81) pairSound81 (lo := 262144) (len := 262144) tightSuffix81_2_262144

end A271775MultiplicityBits
