import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt13631488 : denseFastChecked 13631488 262144 = true := by
  decide +kernel

theorem denseAt13893632 : denseFastChecked 13893632 262144 = true := by
  decide +kernel

theorem denseAt14155776 : denseFastChecked 14155776 262144 = true := by
  decide +kernel

theorem denseAt14417920 : denseFastChecked 14417920 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
