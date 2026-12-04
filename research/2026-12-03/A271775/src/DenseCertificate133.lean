import TightDenseSuffix133
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_81_2883584 : IntervalCovered 231 81 2883584 3044529 :=
  tightRange_sound (by decide : 81 < 231) pairSound231 (lo := 2883584) (len := 160945) tightSuffix231_81_2883584

theorem denseCheck81_74_262144 : IntervalCovered 81 74 262144 422074 :=
  tightRange_sound (by decide : 74 < 81) pairSound81 (lo := 262144) (len := 159930) tightSuffix81_74_262144

theorem denseCheck231_4_0 : IntervalCovered 231 4 0 150348 :=
  joinCoverage (dense_projection (n := 69264) (by decide : 4 < 231) (by decide))
    (tightRange_sound (by decide : 4 < 231) pairSound231 (lo := 69264) (len := 81084) tightSuffix231_4_0)

theorem denseCheck231_25_0 : IntervalCovered 231 25 0 150347 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 25 < 231) (by decide))
    (tightRange_sound (by decide : 25 < 231) pairSound231 (lo := 69263) (len := 81084) tightSuffix231_25_0)

end A271775MultiplicityBits
