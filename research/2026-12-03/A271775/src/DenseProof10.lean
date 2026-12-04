import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt10485760 : denseFastChecked 10485760 262144 = true := by
  decide +kernel

theorem denseAt10747904 : denseFastChecked 10747904 262144 = true := by
  decide +kernel

theorem denseAt11010048 : denseFastChecked 11010048 262144 = true := by
  decide +kernel

theorem denseAt11272192 : denseFastChecked 11272192 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
