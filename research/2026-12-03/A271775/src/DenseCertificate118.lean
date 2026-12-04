import TightDenseSuffix118
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_80_262144 : IntervalCovered 81 80 262144 524288 :=
  tightRange_sound (by decide : 80 < 81) pairSound81 (lo := 262144) (len := 262144) tightSuffix81_80_262144

theorem denseCheck81_2_0 : IntervalCovered 81 2 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 2 < 81) (by decide))
    (tightRange_sound (by decide : 2 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_2_0)

theorem denseCheck81_5_0 : IntervalCovered 81 5 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 5 < 81) (by decide))
    (tightRange_sound (by decide : 5 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_5_0)

theorem denseCheck81_8_0 : IntervalCovered 81 8 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 8 < 81) (by decide))
    (tightRange_sound (by decide : 8 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_8_0)

end A271775MultiplicityBits
