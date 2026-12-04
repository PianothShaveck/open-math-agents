import TightDenseSuffix143
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_21_262144 : IntervalCovered 231 21 262144 337281 :=
  tightRange_sound (by decide : 21 < 231) pairSound231 (lo := 262144) (len := 75137) tightSuffix231_21_262144

theorem denseCheck231_90_0 : IntervalCovered 231 90 0 66623 :=
  dense_projection (n := 66623) (by decide : 90 < 231) (by decide)

theorem denseCheck231_111_0 : IntervalCovered 231 111 0 66623 :=
  dense_projection (n := 66623) (by decide : 111 < 231) (by decide)

theorem denseCheck231_195_0 : IntervalCovered 231 195 0 66623 :=
  dense_projection (n := 66623) (by decide : 195 < 231) (by decide)

end A271775MultiplicityBits
