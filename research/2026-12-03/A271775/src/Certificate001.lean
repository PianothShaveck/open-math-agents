import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_210_10747904 : checkRange 231 210 pairsInput231 10747904 262144 = true := by
  decide +kernel

theorem check231_210_10485760 : checkRange 231 210 pairsInput231 10485760 262144 = true := by
  decide +kernel

theorem check231_210_10223616 : checkRange 231 210 pairsInput231 10223616 262144 = true := by
  decide +kernel

theorem check231_210_9961472 : checkRange 231 210 pairsInput231 9961472 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
