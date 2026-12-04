import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_81_786432 : checkRange 231 81 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_84_786432 : checkRange 231 84 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_96_786432 : checkRange 231 96 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_102_786432 : checkRange 231 102 pairsInput231 786432 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
