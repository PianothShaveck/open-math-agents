import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_222_262144 : checkRange 231 222 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem check231_228_262144 : checkRange 231 228 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem check81_5_1048576 : checkRange 81 5 pairsInput81 1048576 262144 = true := by
  decide +kernel

theorem check81_8_1048576 : checkRange 81 8 pairsInput81 1048576 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
