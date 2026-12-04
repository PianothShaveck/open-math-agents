import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_15_262144 : checkRange 231 15 pairsInput231 262144 4350 = true := by
  decide +kernel

theorem check231_39_262144 : checkRange 231 39 pairsInput231 262144 4350 = true := by
  decide +kernel

theorem check231_99_262144 : checkRange 231 99 pairsInput231 262144 4350 = true := by
  decide +kernel

theorem check231_204_262144 : checkRange 231 204 pairsInput231 262144 4349 = true := by
  decide +kernel


end A271775MultiplicityBits
