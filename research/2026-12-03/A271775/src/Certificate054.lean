import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_41_3145728 : checkRange 81 41 pairsInput81 3145728 262144 = true := by
  decide +kernel

theorem check81_53_3145728 : checkRange 81 53 pairsInput81 3145728 262144 = true := by
  decide +kernel

theorem check81_56_3145728 : checkRange 81 56 pairsInput81 3145728 262144 = true := by
  decide +kernel

theorem check81_5_2883584 : checkRange 81 5 pairsInput81 2883584 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
