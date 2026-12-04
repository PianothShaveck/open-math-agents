import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightSuffix231_21_262144 : tightRange 231 21 pairsInput231 262144 75137 = true := by
  decide +kernel

end A271775MultiplicityBits
