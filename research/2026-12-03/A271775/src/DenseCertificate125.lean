import TightDenseSuffix125
import DenseAll
import AllPairs

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseCheck231_6_0 : IntervalCovered 231 6 0 255941 :=
  joinCoverage (dense_projection (n := 69264) (by decide : 6 < 231) (by decide))
    (tightRange_sound (by decide : 6 < 231) pairSound231 (lo := 69264) (len := 186677) tightSuffix231_6_0)

theorem denseCheck231_162_0 : IntervalCovered 231 162 0 255940 :=
  joinCoverage (dense_projection (n := 69263) (by decide : 162 < 231) (by decide))
    (tightRange_sound (by decide : 162 < 231) pairSound231 (lo := 69263) (len := 186677) tightSuffix231_162_0)

theorem denseCheck81_77_2883584 : IntervalCovered 81 77 2883584 3137244 :=
  tightRange_sound (by decide : 77 < 81) pairSound81 (lo := 2883584) (len := 253660) tightSuffix81_77_2883584

theorem denseCheck231_130_262144 : IntervalCovered 231 130 262144 514069 :=
  tightRange_sound (by decide : 130 < 231) pairSound231 (lo := 262144) (len := 251925) tightSuffix231_130_262144

end A271775MultiplicityBits
