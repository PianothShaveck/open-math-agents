import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck231_153_262144 : tightRange 231 153 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem tightCheck231_168_262144 : tightRange 231 168 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem tightCheck231_174_262144 : tightRange 231 174 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem tightCheck231_175_262144 : tightRange 231 175 pairsInput231 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
