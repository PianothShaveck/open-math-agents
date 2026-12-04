import TightDenseSuffix128
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_91_0 : IntervalCovered 231 91 0 232699 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 91 < 231) (by decide))
    (tightRange_sound (by decide : 91 < 231) pairSound231 (lo := 69263) (len := 163436) tightSuffix231_91_0)

theorem denseCheck231_175_1835008 : IntervalCovered 231 175 1835008 2056277 :=
  tightRange_sound (by decide : 175 < 231) pairSound231 (lo := 1835008) (len := 221269) tightSuffix231_175_1835008

theorem denseCheck81_35_524288 : IntervalCovered 81 35 524288 741049 :=
  tightRange_sound (by decide : 35 < 81) pairSound81 (lo := 524288) (len := 216761) tightSuffix81_35_524288

theorem denseCheck231_97_0 : IntervalCovered 231 97 0 202225 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 97 < 231) (by decide))
    (tightRange_sound (by decide : 97 < 231) pairSound231 (lo := 69263) (len := 132962) tightSuffix231_97_0)

end A271775MultiplicityBits
