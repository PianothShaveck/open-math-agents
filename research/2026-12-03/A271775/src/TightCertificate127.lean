import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck231_33_524288 : tightRange 231 33 pairsInput231 524288 236844 = true := by
  decide +kernel

theorem tightCheck231_54_524288 : tightRange 231 54 pairsInput231 524288 236844 = true := by
  decide +kernel

theorem tightCheck231_153_524288 : tightRange 231 153 pairsInput231 524288 236844 = true := by
  decide +kernel

theorem tightCheck81_50_1835008 : tightRange 81 50 pairsInput81 1835008 236253 = true := by
  decide +kernel


end A271775MultiplicityBits
