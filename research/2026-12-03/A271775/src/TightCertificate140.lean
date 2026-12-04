import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck81_26_1310720 : tightRange 81 26 pairsInput81 1310720 86378 = true := by
  decide +kernel

theorem tightCheck231_228_786432 : tightRange 231 228 pairsInput231 786432 81810 = true := by
  decide +kernel

theorem tightCheck81_14_1048576 : tightRange 81 14 pairsInput81 1048576 81131 = true := by
  decide +kernel

theorem tightCheck81_20_2883584 : tightRange 81 20 pairsInput81 2883584 80614 = true := by
  decide +kernel


end A271775MultiplicityBits
