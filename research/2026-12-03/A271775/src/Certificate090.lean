import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_32_1048576 : checkRange 81 32 pairsInput81 1048576 262144 = true := by
  decide +kernel

theorem check81_41_1048576 : checkRange 81 41 pairsInput81 1048576 262144 = true := by
  decide +kernel

theorem check81_44_1048576 : checkRange 81 44 pairsInput81 1048576 262144 = true := by
  decide +kernel

theorem check81_47_1048576 : checkRange 81 47 pairsInput81 1048576 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
