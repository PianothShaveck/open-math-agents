import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_187_0 : checkRange 231 187 pairsInput231 0 37586 = true := by
  decide +kernel

theorem check231_208_0 : checkRange 231 208 pairsInput231 0 37586 = true := by
  decide +kernel

theorem check81_23_1048576 : checkRange 81 23 pairsInput81 1048576 36395 = true := by
  decide +kernel

theorem check231_27_0 : checkRange 231 27 pairsInput231 0 34538 = true := by
  decide +kernel


end A271775MultiplicityBits
