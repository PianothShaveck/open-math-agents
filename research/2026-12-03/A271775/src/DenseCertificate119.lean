import TightDenseSuffix119
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_11_0 : IntervalCovered 81 11 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 11 < 81) (by decide))
    (tightRange_sound (by decide : 11 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_11_0)

theorem denseCheck81_14_0 : IntervalCovered 81 14 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 14 < 81) (by decide))
    (tightRange_sound (by decide : 14 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_14_0)

theorem denseCheck81_17_0 : IntervalCovered 81 17 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 17 < 81) (by decide))
    (tightRange_sound (by decide : 17 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_17_0)

theorem denseCheck81_20_0 : IntervalCovered 81 20 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 20 < 81) (by decide))
    (tightRange_sound (by decide : 20 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_20_0)

end A271775MultiplicityBits
