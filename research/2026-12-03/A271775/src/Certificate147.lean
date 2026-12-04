import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_193_0 : checkRange 231 193 pairsInput231 0 42876 = true := by
  decide +kernel

theorem check231_61_262144 : checkRange 231 61 pairsInput231 262144 41699 = true := by
  decide +kernel

theorem check231_229_262144 : checkRange 231 229 pairsInput231 262144 41698 = true := by
  decide +kernel

theorem check231_12_1310720 : checkRange 231 12 pairsInput231 1310720 38404 = true := by
  decide +kernel


end A271775MultiplicityBits
