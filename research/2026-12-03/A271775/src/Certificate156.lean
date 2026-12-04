import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_213_0 : checkRange 231 213 pairsInput231 0 16655 = true := by
  decide +kernel

theorem check231_219_0 : checkRange 231 219 pairsInput231 0 16655 = true := by
  decide +kernel

theorem check231_127_0 : checkRange 231 127 pairsInput231 0 13160 = true := by
  decide +kernel

theorem check231_22_0 : checkRange 231 22 pairsInput231 0 12639 = true := by
  decide +kernel


end A271775MultiplicityBits
