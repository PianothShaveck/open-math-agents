import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_41_524288 : checkRange 81 41 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_44_524288 : checkRange 81 44 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_47_524288 : checkRange 81 47 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_50_524288 : checkRange 81 50 pairsInput81 524288 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
