import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_63_262144 : checkRange 231 63 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem check231_72_262144 : checkRange 231 72 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem check231_75_262144 : checkRange 231 75 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem check231_81_262144 : checkRange 231 81 pairsInput231 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
