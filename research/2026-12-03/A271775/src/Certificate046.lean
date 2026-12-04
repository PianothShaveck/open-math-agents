import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_53_3932160 : checkRange 81 53 pairsInput81 3932160 262144 = true := by
  decide +kernel

theorem check81_56_3932160 : checkRange 81 56 pairsInput81 3932160 262144 = true := by
  decide +kernel

theorem check81_17_3670016 : checkRange 81 17 pairsInput81 3670016 262144 = true := by
  decide +kernel

theorem check81_41_3670016 : checkRange 81 41 pairsInput81 3670016 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
