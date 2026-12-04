import TightDenseSuffix123
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_59_0 : IntervalCovered 81 59 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 59 < 81) (by decide))
    (tightRange_sound (by decide : 59 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_59_0)

theorem denseCheck81_62_0 : IntervalCovered 81 62 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 62 < 81) (by decide))
    (tightRange_sound (by decide : 62 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_62_0)

theorem denseCheck81_65_0 : IntervalCovered 81 65 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 65 < 81) (by decide))
    (tightRange_sound (by decide : 65 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_65_0)

theorem denseCheck81_68_0 : IntervalCovered 81 68 0 262144 :=
  joinCoverage (dense_projection (n := 197530) (by decide : 68 < 81) (by decide))
    (tightRange_sound (by decide : 68 < 81) pairSound81 (lo := 197530) (len := 64614) tightSuffix81_68_0)

end A271775MultiplicityBits
