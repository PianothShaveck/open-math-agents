import TightDenseSuffix121
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_35_0 : IntervalCovered 81 35 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 35 < 81) (by decide))
    (tightRange_sound (by decide : 35 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_35_0)

theorem denseCheck81_38_0 : IntervalCovered 81 38 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 38 < 81) (by decide))
    (tightRange_sound (by decide : 38 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_38_0)

theorem denseCheck81_41_0 : IntervalCovered 81 41 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 41 < 81) (by decide))
    (tightRange_sound (by decide : 41 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_41_0)

theorem denseCheck81_44_0 : IntervalCovered 81 44 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 44 < 81) (by decide))
    (tightRange_sound (by decide : 44 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_44_0)

end A271775MultiplicityBits
