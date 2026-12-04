import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_20_2097152 : checkRange 81 20 pairsInput81 2097152 262144 = true := by
  decide +kernel

theorem check81_41_2097152 : checkRange 81 41 pairsInput81 2097152 262144 = true := by
  decide +kernel

theorem check81_53_2097152 : checkRange 81 53 pairsInput81 2097152 262144 = true := by
  decide +kernel

theorem check81_56_2097152 : checkRange 81 56 pairsInput81 2097152 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
