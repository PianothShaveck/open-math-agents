import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightSuffix231_81_2883584 : tightRange 231 81 pairsInput231 2883584 160945 = true := by
  decide +kernel

theorem tightSuffix81_74_262144 : tightRange 81 74 pairsInput81 262144 159930 = true := by
  decide +kernel

theorem tightSuffix231_4_0 : tightRange 231 4 pairsInput231 69264 81084 = true := by
  decide +kernel

theorem tightSuffix231_25_0 : tightRange 231 25 pairsInput231 69263 81084 = true := by
  decide +kernel

end A271775MultiplicityBits
