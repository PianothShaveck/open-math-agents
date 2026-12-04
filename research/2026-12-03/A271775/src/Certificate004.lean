import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_210_8388608 : checkRange 231 210 pairsInput231 8388608 262144 = true := by
  decide +kernel

theorem check231_120_8126464 : checkRange 231 120 pairsInput231 8126464 262144 = true := by
  decide +kernel

theorem check231_186_8126464 : checkRange 231 186 pairsInput231 8126464 262144 = true := by
  decide +kernel

theorem check231_207_8126464 : checkRange 231 207 pairsInput231 8126464 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
