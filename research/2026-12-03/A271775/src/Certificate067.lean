import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_62_2097152 : checkRange 81 62 pairsInput81 2097152 262144 = true := by
  decide +kernel

theorem check81_77_2097152 : checkRange 81 77 pairsInput81 2097152 262144 = true := by
  decide +kernel

theorem check231_12_524288 : checkRange 231 12 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check231_63_524288 : checkRange 231 63 pairsInput231 524288 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
