import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt2097152 : denseFastChecked 2097152 262144 = true := by
  decide +kernel

theorem denseAt2359296 : denseFastChecked 2359296 262144 = true := by
  decide +kernel

theorem denseAt2621440 : denseFastChecked 2621440 262144 = true := by
  decide +kernel

theorem denseAt2883584 : denseFastChecked 2883584 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
