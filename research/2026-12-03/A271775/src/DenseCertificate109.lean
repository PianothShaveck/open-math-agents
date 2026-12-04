import TightDenseSuffix109
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_168_0 : IntervalCovered 231 168 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 168 < 231) (by decide))
    (tightRange_sound (by decide : 168 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_168_0)

theorem denseCheck231_174_0 : IntervalCovered 231 174 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 174 < 231) (by decide))
    (tightRange_sound (by decide : 174 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_174_0)

theorem denseCheck231_175_0 : IntervalCovered 231 175 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 175 < 231) (by decide))
    (tightRange_sound (by decide : 175 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_175_0)

theorem denseCheck231_186_0 : IntervalCovered 231 186 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 186 < 231) (by decide))
    (tightRange_sound (by decide : 186 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_186_0)

end A271775MultiplicityBits
