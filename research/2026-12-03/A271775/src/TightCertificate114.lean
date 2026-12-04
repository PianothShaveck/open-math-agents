import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck81_29_262144 : tightRange 81 29 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_32_262144 : tightRange 81 32 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_35_262144 : tightRange 81 35 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_38_262144 : tightRange 81 38 pairsInput81 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
