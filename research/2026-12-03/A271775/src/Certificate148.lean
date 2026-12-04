import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_96_1310720 : checkRange 231 96 pairsInput231 1310720 38403 = true := by
  decide +kernel

theorem check231_201_1310720 : checkRange 231 201 pairsInput231 1310720 38403 = true := by
  decide +kernel

theorem check231_222_1310720 : checkRange 231 222 pairsInput231 1310720 38403 = true := by
  decide +kernel

theorem check231_145_0 : checkRange 231 145 pairsInput231 0 37587 = true := by
  decide +kernel


end A271775MultiplicityBits
