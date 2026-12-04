import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck81_65_262144 : tightRange 81 65 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_68_262144 : tightRange 81 68 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_71_262144 : tightRange 81 71 pairsInput81 262144 262144 = true := by
  decide +kernel

theorem tightCheck81_77_262144 : tightRange 81 77 pairsInput81 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
