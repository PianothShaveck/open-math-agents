import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck231_84_262144 : tightRange 231 84 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem tightCheck231_96_262144 : tightRange 231 96 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem tightCheck231_102_262144 : tightRange 231 102 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem tightCheck231_105_262144 : tightRange 231 105 pairsInput231 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
