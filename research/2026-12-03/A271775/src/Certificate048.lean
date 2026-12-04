import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_75_1048576 : checkRange 231 75 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_81_1048576 : checkRange 231 81 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_84_1048576 : checkRange 231 84 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_96_1048576 : checkRange 231 96 pairsInput231 1048576 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
