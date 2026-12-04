import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_210_1310720 : checkRange 231 210 pairsInput231 1310720 262144 = true := by
  decide +kernel

theorem check81_41_4194304 : checkRange 81 41 pairsInput81 4194304 262144 = true := by
  decide +kernel

theorem check81_56_4194304 : checkRange 81 56 pairsInput81 4194304 262144 = true := by
  decide +kernel

theorem check81_41_3932160 : checkRange 81 41 pairsInput81 3932160 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
