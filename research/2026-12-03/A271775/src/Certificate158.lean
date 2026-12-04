import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_223_0 : checkRange 231 223 pairsInput231 0 10719 = true := by
  decide +kernel

theorem check231_100_0 : checkRange 231 100 pairsInput231 0 9397 = true := by
  decide +kernel

theorem check231_133_0 : checkRange 231 133 pairsInput231 0 9397 = true := by
  decide +kernel

theorem check231_205_0 : checkRange 231 205 pairsInput231 0 9396 = true := by
  decide +kernel


end A271775MultiplicityBits
