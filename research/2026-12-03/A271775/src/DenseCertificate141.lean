import TightDenseSuffix141
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_38_524288 : IntervalCovered 81 38 524288 602430 :=
  tightRange_sound (by decide : 38 < 81) pairSound81 (lo := 524288) (len := 78142) tightSuffix81_38_524288

theorem denseCheck231_70_0 : IntervalCovered 231 70 0 77071 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 70 < 231) (by decide))
    (tightRange_sound (by decide : 70 < 231) pairSound231 (lo := 69263) (len := 7808) tightSuffix231_70_0)

theorem denseCheck231_79_0 : IntervalCovered 231 79 0 77071 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 79 < 231) (by decide))
    (tightRange_sound (by decide : 79 < 231) pairSound231 (lo := 69263) (len := 7808) tightSuffix231_79_0)

theorem denseCheck231_112_0 : IntervalCovered 231 112 0 77071 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 112 < 231) (by decide))
    (tightRange_sound (by decide : 112 < 231) pairSound231 (lo := 69263) (len := 7808) tightSuffix231_112_0)

end A271775MultiplicityBits
