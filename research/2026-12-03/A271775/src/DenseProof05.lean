import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt5242880 : denseFastChecked 5242880 262144 = true := by
  decide +kernel

theorem denseAt5505024 : denseFastChecked 5505024 262144 = true := by
  decide +kernel

theorem denseAt5767168 : denseFastChecked 5767168 262144 = true := by
  decide +kernel

theorem denseAt6029312 : denseFastChecked 6029312 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
