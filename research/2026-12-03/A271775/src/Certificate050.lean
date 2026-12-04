import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_168_1048576 : checkRange 231 168 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_174_1048576 : checkRange 231 174 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_175_1048576 : checkRange 231 175 pairsInput231 1048576 262144 = true := by
  decide +kernel

theorem check231_186_1048576 : checkRange 231 186 pairsInput231 1048576 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
