import TightDenseSuffix138
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_117_0 : IntervalCovered 231 117 0 109156 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 117 < 231) (by decide))
    (tightRange_sound (by decide : 117 < 231) pairSound231 (lo := 69263) (len := 39893) tightSuffix231_117_0)

theorem denseCheck81_47_2097152 : IntervalCovered 81 47 2097152 2203781 :=
  tightRange_sound (by decide : 47 < 81) pairSound81 (lo := 2097152) (len := 106629) tightSuffix81_47_2097152

theorem denseCheck81_5_3407872 : IntervalCovered 81 5 3407872 3505956 :=
  tightRange_sound (by decide : 5 < 81) pairSound81 (lo := 3407872) (len := 98084) tightSuffix81_5_3407872

theorem denseCheck231_1_0 : IntervalCovered 231 1 0 92069 :=
  joinCoverage (dense_projection (n := 69264) (by decide : 1 < 231) (by decide))
    (tightRange_sound (by decide : 1 < 231) pairSound231 (lo := 69264) (len := 22805) tightSuffix231_1_0)

end A271775MultiplicityBits
