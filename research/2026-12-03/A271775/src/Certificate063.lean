import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_8_2359296 : checkRange 81 8 pairsInput81 2359296 262144 = true := by
  decide +kernel

theorem check81_11_2359296 : checkRange 81 11 pairsInput81 2359296 262144 = true := by
  decide +kernel

theorem check81_17_2359296 : checkRange 81 17 pairsInput81 2359296 262144 = true := by
  decide +kernel

theorem check81_20_2359296 : checkRange 81 20 pairsInput81 2359296 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
