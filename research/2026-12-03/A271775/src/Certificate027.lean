import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_63_3145728 : checkRange 231 63 pairsInput231 3145728 262144 = true := by
  decide +kernel

theorem check231_105_3145728 : checkRange 231 105 pairsInput231 3145728 262144 = true := by
  decide +kernel

theorem check231_120_3145728 : checkRange 231 120 pairsInput231 3145728 262144 = true := by
  decide +kernel

theorem check231_186_3145728 : checkRange 231 186 pairsInput231 3145728 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
