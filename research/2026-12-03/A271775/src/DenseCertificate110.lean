import TightDenseSuffix110
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_201_0 : IntervalCovered 231 201 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 201 < 231) (by decide))
    (tightRange_sound (by decide : 201 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_201_0)

theorem denseCheck231_204_0 : IntervalCovered 231 204 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 204 < 231) (by decide))
    (tightRange_sound (by decide : 204 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_204_0)

theorem denseCheck231_207_0 : IntervalCovered 231 207 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 207 < 231) (by decide))
    (tightRange_sound (by decide : 207 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_207_0)

theorem denseCheck231_210_0 : IntervalCovered 231 210 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 210 < 231) (by decide))
    (tightRange_sound (by decide : 210 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_210_0)

end A271775MultiplicityBits
