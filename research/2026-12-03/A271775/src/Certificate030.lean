import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_63_2621440 : checkRange 231 63 pairsInput231 2621440 262144 = true := by
  decide +kernel

theorem check231_81_2621440 : checkRange 231 81 pairsInput231 2621440 262144 = true := by
  decide +kernel

theorem check231_105_2621440 : checkRange 231 105 pairsInput231 2621440 262144 = true := by
  decide +kernel

theorem check231_120_2621440 : checkRange 231 120 pairsInput231 2621440 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
