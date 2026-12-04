import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck81_32_1572864 : tightRange 81 32 pairsInput81 1572864 251375 = true := by
  decide +kernel

theorem tightCheck81_80_524288 : tightRange 81 80 pairsInput81 524288 247316 = true := by
  decide +kernel

theorem tightCheck231_72_786432 : tightRange 231 72 pairsInput231 786432 237330 = true := by
  decide +kernel

theorem tightCheck231_141_786432 : tightRange 231 141 pairsInput231 786432 237329 = true := by
  decide +kernel


end A271775MultiplicityBits
