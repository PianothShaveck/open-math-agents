import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_11_524288 : checkRange 81 11 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_14_524288 : checkRange 81 14 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_17_524288 : checkRange 81 17 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_20_524288 : checkRange 81 20 pairsInput81 524288 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
