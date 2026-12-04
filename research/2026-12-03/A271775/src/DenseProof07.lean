import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt7340032 : denseFastChecked 7340032 262144 = true := by
  decide +kernel

theorem denseAt7602176 : denseFastChecked 7602176 262144 = true := by
  decide +kernel

theorem denseAt7864320 : denseFastChecked 7864320 262144 = true := by
  decide +kernel

theorem denseAt8126464 : denseFastChecked 8126464 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
