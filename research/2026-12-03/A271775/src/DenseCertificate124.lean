import TightDenseSuffix124
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck81_71_0 : IntervalCovered 81 71 0 262144 :=
  joinCoverage (dense_projection (n := 197529) (by decide : 71 < 81) (by decide))
    (tightRange_sound (by decide : 71 < 81) pairSound81 (lo := 197529) (len := 64615) tightSuffix81_71_0)

theorem denseCheck81_74_0 : IntervalCovered 81 74 0 262144 :=
  joinCoverage (dense_projection (n := 197529) (by decide : 74 < 81) (by decide))
    (tightRange_sound (by decide : 74 < 81) pairSound81 (lo := 197529) (len := 64615) tightSuffix81_74_0)

theorem denseCheck81_77_0 : IntervalCovered 81 77 0 262144 :=
  joinCoverage (dense_projection (n := 197529) (by decide : 77 < 81) (by decide))
    (tightRange_sound (by decide : 77 < 81) pairSound81 (lo := 197529) (len := 64615) tightSuffix81_77_0)

theorem denseCheck81_80_0 : IntervalCovered 81 80 0 262144 :=
  joinCoverage (dense_projection (n := 197529) (by decide : 80 < 81) (by decide))
    (tightRange_sound (by decide : 80 < 81) pairSound81 (lo := 197529) (len := 64615) tightSuffix81_80_0)

end A271775MultiplicityBits
