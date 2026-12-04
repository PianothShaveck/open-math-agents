import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_210_524288 : checkRange 231 210 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check231_222_524288 : checkRange 231 222 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check231_228_524288 : checkRange 231 228 pairsInput231 524288 262144 = true := by
  decide +kernel

theorem check81_5_1835008 : checkRange 81 5 pairsInput81 1835008 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
