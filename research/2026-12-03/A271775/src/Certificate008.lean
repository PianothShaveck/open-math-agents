import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_210_7340032 : checkRange 231 210 pairsInput231 7340032 262144 = true := by
  decide +kernel

theorem check231_63_7077888 : checkRange 231 63 pairsInput231 7077888 262144 = true := by
  decide +kernel

theorem check231_120_7077888 : checkRange 231 120 pairsInput231 7077888 262144 = true := by
  decide +kernel

theorem check231_186_7077888 : checkRange 231 186 pairsInput231 7077888 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
