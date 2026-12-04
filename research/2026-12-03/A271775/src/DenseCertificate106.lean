import TightDenseSuffix106
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_96_0 : IntervalCovered 231 96 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 96 < 231) (by decide))
    (tightRange_sound (by decide : 96 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_96_0)

theorem denseCheck231_99_0 : IntervalCovered 231 99 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 99 < 231) (by decide))
    (tightRange_sound (by decide : 99 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_99_0)

theorem denseCheck231_102_0 : IntervalCovered 231 102 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 102 < 231) (by decide))
    (tightRange_sound (by decide : 102 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_102_0)

theorem denseCheck231_105_0 : IntervalCovered 231 105 0 262144 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 105 < 231) (by decide))
    (tightRange_sound (by decide : 105 < 231) pairSound231 (lo := 69263) (len := 192881) tightSuffix231_105_0)

end A271775MultiplicityBits
