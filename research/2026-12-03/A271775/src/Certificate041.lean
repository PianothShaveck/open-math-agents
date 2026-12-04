import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_41_4718592 : checkRange 81 41 pairsInput81 4718592 262144 = true := by
  decide +kernel

theorem check81_41_4456448 : checkRange 81 41 pairsInput81 4456448 262144 = true := by
  decide +kernel

theorem check81_56_4456448 : checkRange 81 56 pairsInput81 4456448 262144 = true := by
  decide +kernel

theorem check231_63_1310720 : checkRange 231 63 pairsInput231 1310720 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
