import TightDenseSuffix134
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_172_0 : IntervalCovered 231 172 0 150347 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 172 < 231) (by decide))
    (tightRange_sound (by decide : 172 < 231) pairSound231 (lo := 69263) (len := 81084) tightSuffix231_172_0)

theorem denseCheck81_53_4194304 : IntervalCovered 81 53 4194304 4339881 :=
  tightRange_sound (by decide : 53 < 81) pairSound81 (lo := 4194304) (len := 145577) tightSuffix81_53_4194304

theorem denseCheck231_36_0 : IntervalCovered 231 36 0 138151 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 36 < 231) (by decide))
    (tightRange_sound (by decide : 36 < 231) pairSound231 (lo := 69263) (len := 68888) tightSuffix231_36_0)

theorem denseCheck81_65_1572864 : IntervalCovered 81 65 1572864 1709363 :=
  tightRange_sound (by decide : 65 < 81) pairSound81 (lo := 1572864) (len := 136499) tightSuffix81_65_1572864

end A271775MultiplicityBits
