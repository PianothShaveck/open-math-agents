import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_77_786432 : checkRange 81 77 pairsInput81 786432 262144 = true := by
  decide +kernel

theorem check81_2_524288 : checkRange 81 2 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_5_524288 : checkRange 81 5 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem check81_8_524288 : checkRange 81 8 pairsInput81 524288 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
