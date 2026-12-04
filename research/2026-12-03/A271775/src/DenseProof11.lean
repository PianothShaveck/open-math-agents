import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt11534336 : denseFastChecked 11534336 262144 = true := by
  decide +kernel

theorem denseAt11796480 : denseFastChecked 11796480 262144 = true := by
  decide +kernel

theorem denseAt12058624 : denseFastChecked 12058624 262144 = true := by
  decide +kernel

theorem denseAt12320768 : denseFastChecked 12320768 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
