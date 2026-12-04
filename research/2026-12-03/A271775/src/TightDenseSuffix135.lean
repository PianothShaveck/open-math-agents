import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightSuffix231_102_2097152 : tightRange 231 102 pairsInput231 2097152 128628 = true := by
  decide +kernel

theorem tightSuffix231_19_0 : tightRange 231 19 pairsInput231 69263 59255 = true := by
  decide +kernel

theorem tightSuffix231_160_0 : tightRange 231 160 pairsInput231 69263 59254 = true := by
  decide +kernel

theorem tightSuffix81_62_2359296 : tightRange 81 62 pairsInput81 2359296 128496 = true := by
  decide +kernel

end A271775MultiplicityBits
