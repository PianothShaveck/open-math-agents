import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_10_0 : checkRange 231 10 pairsInput231 0 206 = true := by
  decide +kernel

theorem check231_31_0 : checkRange 231 31 pairsInput231 0 206 = true := by
  decide +kernel

theorem check231_148_0 : checkRange 231 148 pairsInput231 0 205 = true := by
  decide +kernel

theorem check231_73_0 : checkRange 231 73 pairsInput231 0 84 = true := by
  decide +kernel


end A271775MultiplicityBits
