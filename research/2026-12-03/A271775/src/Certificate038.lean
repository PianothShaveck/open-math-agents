import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_63_1572864 : checkRange 231 63 pairsInput231 1572864 262144 = true := by
  decide +kernel

theorem check231_75_1572864 : checkRange 231 75 pairsInput231 1572864 262144 = true := by
  decide +kernel

theorem check231_81_1572864 : checkRange 231 81 pairsInput231 1572864 262144 = true := by
  decide +kernel

theorem check231_102_1572864 : checkRange 231 102 pairsInput231 1572864 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
