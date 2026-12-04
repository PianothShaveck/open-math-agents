import TightDenseSuffix102
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_68_524288 : IntervalCovered 81 68 524288 786432 :=
  tightRange_sound (by decide : 68 < 81) pairSound81 (lo := 524288) (len := 262144) tightSuffix81_68_524288

theorem denseCheck81_77_524288 : IntervalCovered 81 77 524288 786432 :=
  tightRange_sound (by decide : 77 < 81) pairSound81 (lo := 524288) (len := 262144) tightSuffix81_77_524288

theorem denseCheck231_12_0 : IntervalCovered 231 12 0 262144 :=
  joinCoverage (dense_projection (n := 69264) (by decide : 12 < 231) (by decide))
    (tightRange_sound (by decide : 12 < 231) pairSound231 (lo := 69264) (len := 192880) tightSuffix231_12_0)

theorem denseCheck231_15_0 : IntervalCovered 231 15 0 262144 :=
  joinCoverage (dense_projection (n := 69264) (by decide : 15 < 231) (by decide))
    (tightRange_sound (by decide : 15 < 231) pairSound231 (lo := 69264) (len := 192880) tightSuffix231_15_0)

end A271775MultiplicityBits
