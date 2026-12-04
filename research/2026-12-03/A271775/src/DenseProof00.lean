import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt0 : denseFastChecked 0 262144 = true := by
  decide +kernel

theorem denseAt262144 : denseFastChecked 262144 262144 = true := by
  decide +kernel

theorem denseAt524288 : denseFastChecked 524288 262144 = true := by
  decide +kernel

theorem denseAt786432 : denseFastChecked 786432 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
