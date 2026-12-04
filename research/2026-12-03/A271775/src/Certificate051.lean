import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_201_1048576 : checkRange 231 201 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_207_1048576 : checkRange 231 207 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_210_1048576 : checkRange 231 210 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_222_1048576 : checkRange 231 222 pairsInput231 1048576 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
