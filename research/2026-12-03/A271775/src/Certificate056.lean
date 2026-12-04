import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_56_2883584 : checkRange 81 56 pairsInput81 2883584 262144 = true := by
  decide +kernel

theorem check231_12_786432 : checkRange 231 12 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_63_786432 : checkRange 231 63 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_75_786432 : checkRange 231 75 pairsInput231 786432 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
