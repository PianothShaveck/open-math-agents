import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt1048576 : denseFastChecked 1048576 262144 = true := by
  decide +kernel

theorem denseAt1310720 : denseFastChecked 1310720 262144 = true := by
  decide +kernel

theorem denseAt1572864 : denseFastChecked 1572864 262144 = true := by
  decide +kernel

theorem denseAt1835008 : denseFastChecked 1835008 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
