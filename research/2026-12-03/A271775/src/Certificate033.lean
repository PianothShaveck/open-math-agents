import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_207_2359296 : checkRange 231 207 pairsInput231 2359296 262144 = true := by
  decide +kernel

theorem check231_210_2359296 : checkRange 231 210 pairsInput231 2359296 262144 = true := by
  decide +kernel

theorem check231_63_2097152 : checkRange 231 63 pairsInput231 2097152 262144 = true := by
  decide +kernel

theorem check231_81_2097152 : checkRange 231 81 pairsInput231 2097152 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
