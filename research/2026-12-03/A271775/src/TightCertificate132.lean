import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck231_165_262144 : tightRange 231 165 pairsInput231 262144 174479 = true := by
  decide +kernel

theorem tightCheck231_84_1572864 : tightRange 231 84 pairsInput231 1572864 173628 = true := by
  decide +kernel

theorem tightCheck231_168_1572864 : tightRange 231 168 pairsInput231 1572864 173628 = true := by
  decide +kernel

theorem tightCheck81_2_1048576 : tightRange 81 2 pairsInput81 1048576 165560 = true := by
  decide +kernel


end A271775MultiplicityBits
