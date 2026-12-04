import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_53_3670016 : checkRange 81 53 pairsInput81 3670016 262144 = true := by
  decide +kernel

theorem check81_56_3670016 : checkRange 81 56 pairsInput81 3670016 262144 = true := by
  decide +kernel

theorem check231_12_1048576 : checkRange 231 12 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_63_1048576 : checkRange 231 63 pairsInput231 1048576 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
