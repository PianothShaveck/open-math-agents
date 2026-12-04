import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_23_524288 : checkRange 81 23 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_26_524288 : checkRange 81 26 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_29_524288 : checkRange 81 29 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_32_524288 : checkRange 81 32 pairsInput81 524288 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
