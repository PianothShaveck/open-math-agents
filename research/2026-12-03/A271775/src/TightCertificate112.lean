import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck81_5_262144 : tightRange 81 5 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_8_262144 : tightRange 81 8 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_11_262144 : tightRange 81 11 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_14_262144 : tightRange 81 14 pairsInput81 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
