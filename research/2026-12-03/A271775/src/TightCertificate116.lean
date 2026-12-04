import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck81_53_262144 : tightRange 81 53 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_56_262144 : tightRange 81 56 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_59_262144 : tightRange 81 59 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_62_262144 : tightRange 81 62 pairsInput81 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
