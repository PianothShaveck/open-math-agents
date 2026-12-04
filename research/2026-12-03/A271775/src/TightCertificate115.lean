import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck81_41_262144 : tightRange 81 41 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_44_262144 : tightRange 81 44 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_47_262144 : tightRange 81 47 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_50_262144 : tightRange 81 50 pairsInput81 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
