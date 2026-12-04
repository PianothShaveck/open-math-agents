import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck81_17_262144 : tightRange 81 17 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_20_262144 : tightRange 81 20 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_23_262144 : tightRange 81 23 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_26_262144 : tightRange 81 26 pairsInput81 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
