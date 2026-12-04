import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightSuffix81_80_262144 : tightRange 81 80 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightSuffix81_2_0 : tightRange 81 2 pairsInput81 197530 64614 = true := by
  decide +kernel

theorem tightSuffix81_5_0 : tightRange 81 5 pairsInput81 197530 64614 = true := by
  decide +kernel

theorem tightSuffix81_8_0 : tightRange 81 8 pairsInput81 197530 64614 = true := by
  decide +kernel

end A271775MultiplicityBits
