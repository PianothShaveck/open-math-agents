import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check81_56_3407872 : checkRange 81 56 pairsInput81 3407872 262144 = true := by
  decide +kernel

theorem check81_5_3145728 : checkRange 81 5 pairsInput81 3145728 262144 = true := by
  decide +kernel

theorem check81_11_3145728 : checkRange 81 11 pairsInput81 3145728 262144 = true := by
  decide +kernel

theorem check81_17_3145728 : checkRange 81 17 pairsInput81 3145728 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
