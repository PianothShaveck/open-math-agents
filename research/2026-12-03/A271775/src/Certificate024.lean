import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_207_3932160 : checkRange 231 207 pairsInput231 3932160 262144 = true := by
  decide +kernel

theorem check231_210_3932160 : checkRange 231 210 pairsInput231 3932160 262144 = true := by
  decide +kernel

theorem check231_63_3670016 : checkRange 231 63 pairsInput231 3670016 262144 = true := by
  decide +kernel

theorem check231_120_3670016 : checkRange 231 120 pairsInput231 3670016 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
