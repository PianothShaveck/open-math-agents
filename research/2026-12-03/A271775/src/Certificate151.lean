import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_11_3670016 : checkRange 81 11 pairsInput81 3670016 32031 = true := by
  decide +kernel

theorem check81_59_524288 : checkRange 81 59 pairsInput81 524288 28484 = true := by
  decide +kernel

theorem check231_30_524288 : checkRange 231 30 pairsInput231 524288 28313 = true := by
  decide +kernel

theorem check231_147_524288 : checkRange 231 147 pairsInput231 524288 28313 = true := by
  decide +kernel


end A271775MultiplicityBits
