import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_210_5242880 : checkRange 231 210 pairsInput231 5242880 262144 = true := by
  decide +kernel

theorem check231_63_4980736 : checkRange 231 63 pairsInput231 4980736 262144 = true := by
  decide +kernel

theorem check231_120_4980736 : checkRange 231 120 pairsInput231 4980736 262144 = true := by
  decide +kernel

theorem check231_186_4980736 : checkRange 231 186 pairsInput231 4980736 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
