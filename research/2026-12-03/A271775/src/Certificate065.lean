import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_5_2097152 : checkRange 81 5 pairsInput81 2097152 262144 = true := by
  decide +kernel

theorem check81_8_2097152 : checkRange 81 8 pairsInput81 2097152 262144 = true := by
  decide +kernel

theorem check81_11_2097152 : checkRange 81 11 pairsInput81 2097152 262144 = true := by
  decide +kernel

theorem check81_17_2097152 : checkRange 81 17 pairsInput81 2097152 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
