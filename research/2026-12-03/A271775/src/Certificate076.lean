import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_11_1572864 : checkRange 81 11 pairsInput81 1572864 262144 = true := by
  decide +kernel

theorem check81_17_1572864 : checkRange 81 17 pairsInput81 1572864 262144 = true := by
  decide +kernel

theorem check81_20_1572864 : checkRange 81 20 pairsInput81 1572864 262144 = true := by
  decide +kernel

theorem check81_41_1572864 : checkRange 81 41 pairsInput81 1572864 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
