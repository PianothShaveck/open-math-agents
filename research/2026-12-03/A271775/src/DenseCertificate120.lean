import TightDenseSuffix120
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_23_0 : IntervalCovered 81 23 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 23 < 81) (by decide))
    (tightRange_sound (by decide : 23 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_23_0)

theorem denseCheck81_26_0 : IntervalCovered 81 26 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 26 < 81) (by decide))
    (tightRange_sound (by decide : 26 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_26_0)

theorem denseCheck81_29_0 : IntervalCovered 81 29 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 29 < 81) (by decide))
    (tightRange_sound (by decide : 29 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_29_0)

theorem denseCheck81_32_0 : IntervalCovered 81 32 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 32 < 81) (by decide))
    (tightRange_sound (by decide : 32 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_32_0)

end A271775MultiplicityBits
