import TightDenseSuffix135
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_102_2097152 : IntervalCovered 231 102 2097152 2225780 :=
  tightRange_sound (by decide : 102 < 231) pairSound231 (lo := 2097152) (len := 128628) tightSuffix231_102_2097152

theorem denseCheck231_19_0 : IntervalCovered 231 19 0 128518 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 19 < 231) (by decide))
    (tightRange_sound (by decide : 19 < 231) pairSound231 (lo := 69263) (len := 59255) tightSuffix231_19_0)

theorem denseCheck231_160_0 : IntervalCovered 231 160 0 128517 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 160 < 231) (by decide))
    (tightRange_sound (by decide : 160 < 231) pairSound231 (lo := 69263) (len := 59254) tightSuffix231_160_0)

theorem denseCheck81_62_2359296 : IntervalCovered 81 62 2359296 2487792 :=
  tightRange_sound (by decide : 62 < 81) pairSound81 (lo := 2359296) (len := 128496) tightSuffix81_62_2359296

end A271775MultiplicityBits
