import TightDenseSuffix129
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_142_0 : IntervalCovered 231 142 0 202224 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 142 < 231) (by decide))
    (tightRange_sound (by decide : 142 < 231) pairSound231 (lo := 69263) (len := 132961) tightSuffix231_142_0)

theorem denseCheck231_120_8650752 : IntervalCovered 231 120 8650752 8841615 :=
  tightRange_sound (by decide : 120 < 231) pairSound231 (lo := 8650752) (len := 190863) tightSuffix231_120_8650752

theorem denseCheck231_186_8650752 : IntervalCovered 231 186 8650752 8841615 :=
  tightRange_sound (by decide : 186 < 231) pairSound231 (lo := 8650752) (len := 190863) tightSuffix231_186_8650752

theorem denseCheck231_207_8650752 : IntervalCovered 231 207 8650752 8841615 :=
  tightRange_sound (by decide : 207 < 231) pairSound231 (lo := 8650752) (len := 190863) tightSuffix231_207_8650752

end A271775MultiplicityBits
