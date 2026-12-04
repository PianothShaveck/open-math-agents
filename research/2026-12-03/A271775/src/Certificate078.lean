import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_62_1572864 : checkRange 81 62 pairsInput81 1572864 262144 = true := by
  decide +kernel

theorem check81_77_1572864 : checkRange 81 77 pairsInput81 1572864 262144 = true := by
  decide +kernel

theorem check81_5_1310720 : checkRange 81 5 pairsInput81 1310720 262144 = true := by
  decide +kernel

theorem check81_8_1310720 : checkRange 81 8 pairsInput81 1310720 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
