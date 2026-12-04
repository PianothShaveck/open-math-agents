import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightSuffix231_6_0 : tightRange 231 6 pairsInput231 69264 186677 = true := by
  decide +kernel

theorem tightSuffix231_162_0 : tightRange 231 162 pairsInput231 69263 186677 = true := by
  decide +kernel

theorem tightSuffix81_77_2883584 : tightRange 81 77 pairsInput81 2883584 253660 = true := by
  decide +kernel

theorem tightSuffix231_130_262144 : tightRange 231 130 pairsInput231 262144 251925 = true := by
  decide +kernel

end A271775MultiplicityBits
