import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_53_524288 : checkRange 81 53 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_56_524288 : checkRange 81 56 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_62_524288 : checkRange 81 62 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_65_524288 : checkRange 81 65 pairsInput81 524288 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
