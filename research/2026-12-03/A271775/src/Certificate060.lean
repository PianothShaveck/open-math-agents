import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_207_786432 : checkRange 231 207 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_210_786432 : checkRange 231 210 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check231_222_786432 : checkRange 231 222 pairsInput231 786432 262144 = true := by
  decide +kernel

theorem check81_5_2621440 : checkRange 81 5 pairsInput81 2621440 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
