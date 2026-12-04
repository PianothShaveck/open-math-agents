import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck81_29_786432 : tightRange 81 29 pairsInput81 786432 116237 = true := by
  decide +kernel

theorem tightCheck231_75_2097152 : tightRange 231 75 pairsInput231 2097152 113252 = true := by
  decide +kernel

theorem tightCheck231_138_2097152 : tightRange 231 138 pairsInput231 2097152 113252 = true := by
  decide +kernel

theorem tightCheck231_174_2097152 : tightRange 231 174 pairsInput231 2097152 113251 = true := by
  decide +kernel


end A271775MultiplicityBits
