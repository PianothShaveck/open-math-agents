import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_12_262144 : checkRange 231 12 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem check231_30_262144 : checkRange 231 30 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem check231_33_262144 : checkRange 231 33 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem check231_54_262144 : checkRange 231 54 pairsInput231 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
