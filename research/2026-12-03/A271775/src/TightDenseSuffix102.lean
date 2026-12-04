import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightSuffix81_68_524288 : tightRange 81 68 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem tightSuffix81_77_524288 : tightRange 81 77 pairsInput81 524288 262144 = true := by
  decide +kernel

theorem tightSuffix231_12_0 : tightRange 231 12 pairsInput231 69264 192880 = true := by
  decide +kernel

theorem tightSuffix231_15_0 : tightRange 231 15 pairsInput231 69264 192880 = true := by
  decide +kernel

end A271775MultiplicityBits
