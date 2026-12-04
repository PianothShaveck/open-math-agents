import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_60_0 : checkRange 231 60 pairsInput231 0 6822 = true := by
  decide +kernel

theorem check231_129_0 : checkRange 231 129 pairsInput231 0 6822 = true := by
  decide +kernel

theorem check231_225_0 : checkRange 231 225 pairsInput231 0 6822 = true := by
  decide +kernel

theorem check231_40_0 : checkRange 231 40 pairsInput231 0 5391 = true := by
  decide +kernel


end A271775MultiplicityBits
