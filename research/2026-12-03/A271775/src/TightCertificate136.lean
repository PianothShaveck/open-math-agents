import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck231_18_262144 : tightRange 231 18 pairsInput231 262144 128030 = true := by
  decide +kernel

theorem tightCheck231_123_262144 : tightRange 231 123 pairsInput231 262144 128029 = true := by
  decide +kernel

theorem tightCheck231_210_12058624 : tightRange 231 210 pairsInput231 12058624 119489 = true := by
  decide +kernel

theorem tightCheck231_63_7340032 : tightRange 231 63 pairsInput231 7340032 117549 = true := by
  decide +kernel


end A271775MultiplicityBits
