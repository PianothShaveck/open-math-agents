import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_105_786432 : checkRange 231 105 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_120_786432 : checkRange 231 120 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_138_786432 : checkRange 231 138 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_168_786432 : checkRange 231 168 pairsInput231 786432 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
