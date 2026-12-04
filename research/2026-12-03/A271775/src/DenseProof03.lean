import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt3145728 : denseFastChecked 3145728 262144 = true := by
  decide +kernel

theorem denseAt3407872 : denseFastChecked 3407872 262144 = true := by
  decide +kernel

theorem denseAt3670016 : denseFastChecked 3670016 262144 = true := by
  decide +kernel

theorem denseAt3932160 : denseFastChecked 3932160 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
