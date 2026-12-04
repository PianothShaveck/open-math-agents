import TightDenseSuffix142
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_154_0 : IntervalCovered 231 154 0 77071 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 154 < 231) (by decide))
    (tightRange_sound (by decide : 154 < 231) pairSound231 (lo := 69263) (len := 7808) tightSuffix231_154_0)

theorem denseCheck81_41_4980736 : IntervalCovered 81 41 4980736 5056790 :=
  tightRange_sound (by decide : 41 < 81) pairSound81 (lo := 4980736) (len := 76054) tightSuffix81_41_4980736

theorem denseCheck231_28_0 : IntervalCovered 231 28 0 75961 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 28 < 231) (by decide))
    (tightRange_sound (by decide : 28 < 231) pairSound231 (lo := 69263) (len := 6698) tightSuffix231_28_0)

theorem denseCheck231_217_0 : IntervalCovered 231 217 0 75960 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 217 < 231) (by decide))
    (tightRange_sound (by decide : 217 < 231) pairSound231 (lo := 69263) (len := 6697) tightSuffix231_217_0)

end A271775MultiplicityBits
