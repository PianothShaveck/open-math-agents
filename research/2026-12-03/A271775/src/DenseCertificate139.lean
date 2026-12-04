import TightDenseSuffix139
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_67_0 : IntervalCovered 231 67 0 92069 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 67 < 231) (by decide))
    (tightRange_sound (by decide : 67 < 231) pairSound231 (lo := 69263) (len := 22806) tightSuffix231_67_0)

theorem denseCheck231_151_0 : IntervalCovered 231 151 0 92069 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 151 < 231) (by decide))
    (tightRange_sound (by decide : 151 < 231) pairSound231 (lo := 69263) (len := 22806) tightSuffix231_151_0)

theorem denseCheck231_190_0 : IntervalCovered 231 190 0 92069 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 190 < 231) (by decide))
    (tightRange_sound (by decide : 190 < 231) pairSound231 (lo := 69263) (len := 22806) tightSuffix231_190_0)

theorem denseCheck81_56_4718592 : IntervalCovered 81 56 4718592 4808652 :=
  tightRange_sound (by decide : 56 < 81) pairSound81 (lo := 4718592) (len := 90060) tightSuffix81_56_4718592

end A271775MultiplicityBits
