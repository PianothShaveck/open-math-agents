import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_96_524288 : checkRange 231 96 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check231_102_524288 : checkRange 231 102 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check231_105_524288 : checkRange 231 105 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check231_120_524288 : checkRange 231 120 pairsInput231 524288 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
