import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_8_2621440 : checkRange 81 8 pairsInput81 2621440 18236 = true := by
  decide +kernel

theorem check231_3_0 : checkRange 231 3 pairsInput231 0 16656 = true := by
  decide +kernel

theorem check231_51_0 : checkRange 231 51 pairsInput231 0 16656 = true := by
  decide +kernel

theorem check231_87_0 : checkRange 231 87 pairsInput231 0 16656 = true := by
  decide +kernel


end A271775MultiplicityBits
