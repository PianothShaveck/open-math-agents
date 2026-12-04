import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_75_1310720 : checkRange 231 75 pairsInput231 1310720 262144 = true := by
  decide +kernel

theorem check231_81_1310720 : checkRange 231 81 pairsInput231 1310720 262144 = true := by
  decide +kernel

theorem check231_84_1310720 : checkRange 231 84 pairsInput231 1310720 262144 = true := by
  decide +kernel

theorem check231_102_1310720 : checkRange 231 102 pairsInput231 1310720 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
