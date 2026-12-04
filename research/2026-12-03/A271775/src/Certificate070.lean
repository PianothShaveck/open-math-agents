import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_138_524288 : checkRange 231 138 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check231_141_524288 : checkRange 231 141 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check231_168_524288 : checkRange 231 168 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check231_174_524288 : checkRange 231 174 pairsInput231 524288 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
