import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_63_4194304 : checkRange 231 63 pairsInput231 4194304 262144 = true := by
  decide +kernel

theorem check231_120_4194304 : checkRange 231 120 pairsInput231 4194304 262144 = true := by
  decide +kernel

theorem check231_186_4194304 : checkRange 231 186 pairsInput231 4194304 262144 = true := by
  decide +kernel

theorem check231_207_4194304 : checkRange 231 207 pairsInput231 4194304 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
