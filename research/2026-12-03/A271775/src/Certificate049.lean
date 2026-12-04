import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_102_1048576 : checkRange 231 102 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_105_1048576 : checkRange 231 105 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_120_1048576 : checkRange 231 120 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_138_1048576 : checkRange 231 138 pairsInput231 1048576 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
