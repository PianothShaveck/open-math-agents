import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_53_2621440 : checkRange 81 53 pairsInput81 2621440 262144 = true := by
  decide +kernel

theorem check81_56_2621440 : checkRange 81 56 pairsInput81 2621440 262144 = true := by
  decide +kernel

theorem check81_77_2621440 : checkRange 81 77 pairsInput81 2621440 262144 = true := by
  decide +kernel

theorem check81_5_2359296 : checkRange 81 5 pairsInput81 2359296 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
