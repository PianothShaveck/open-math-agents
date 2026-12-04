import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_11_2883584 : checkRange 81 11 pairsInput81 2883584 262144 = true := by
  decide +kernel

theorem check81_17_2883584 : checkRange 81 17 pairsInput81 2883584 262144 = true := by
  decide +kernel

theorem check81_41_2883584 : checkRange 81 41 pairsInput81 2883584 262144 = true := by
  decide +kernel

theorem check81_53_2883584 : checkRange 81 53 pairsInput81 2883584 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
