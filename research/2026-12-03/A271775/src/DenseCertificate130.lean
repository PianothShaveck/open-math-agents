import TightDenseSuffix130
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_9_0 : IntervalCovered 231 9 0 190283 :=
  joinCoverage (dense_projection (n := 69264) (by decide : 9 < 231) (by decide))
    (tightRange_sound (by decide : 9 < 231) pairSound231 (lo := 69264) (len := 121019) tightSuffix231_9_0)

theorem denseCheck231_42_0 : IntervalCovered 231 42 0 190283 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 42 < 231) (by decide))
    (tightRange_sound (by decide : 42 < 231) pairSound231 (lo := 69263) (len := 121020) tightSuffix231_42_0)

theorem denseCheck81_68_786432 : IntervalCovered 81 68 786432 974133 :=
  tightRange_sound (by decide : 68 < 81) pairSound81 (lo := 786432) (len := 187701) tightSuffix81_68_786432

theorem denseCheck81_71_524288 : IntervalCovered 81 71 524288 711703 :=
  tightRange_sound (by decide : 71 < 81) pairSound81 (lo := 524288) (len := 187415) tightSuffix81_71_524288

end A271775MultiplicityBits
