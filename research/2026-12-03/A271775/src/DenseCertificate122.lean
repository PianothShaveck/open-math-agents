import TightDenseSuffix122
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_47_0 : IntervalCovered 81 47 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 47 < 81) (by decide))
    (tightRange_sound (by decide : 47 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_47_0)

theorem denseCheck81_50_0 : IntervalCovered 81 50 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 50 < 81) (by decide))
    (tightRange_sound (by decide : 50 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_50_0)

theorem denseCheck81_53_0 : IntervalCovered 81 53 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 53 < 81) (by decide))
    (tightRange_sound (by decide : 53 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_53_0)

theorem denseCheck81_56_0 : IntervalCovered 81 56 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 56 < 81) (by decide))
    (tightRange_sound (by decide : 56 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_56_0)

end A271775MultiplicityBits
