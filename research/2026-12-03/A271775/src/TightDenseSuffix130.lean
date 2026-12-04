import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightSuffix231_9_0 : tightRange 231 9 pairsInput231 69264 121019 = true := by
  decide +kernel

theorem tightSuffix231_42_0 : tightRange 231 42 pairsInput231 69263 121020 = true := by
  decide +kernel

theorem tightSuffix81_68_786432 : tightRange 81 68 pairsInput81 786432 187701 = true := by
  decide +kernel

theorem tightSuffix81_71_524288 : tightRange 81 71 pairsInput81 524288 187415 = true := by
  decide +kernel

end A271775MultiplicityBits
