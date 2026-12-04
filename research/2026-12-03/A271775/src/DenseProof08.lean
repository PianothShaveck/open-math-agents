import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt8388608 : denseFastChecked 8388608 262144 = true := by
  decide +kernel

theorem denseAt8650752 : denseFastChecked 8650752 262144 = true := by
  decide +kernel

theorem denseAt8912896 : denseFastChecked 8912896 262144 = true := by
  decide +kernel

theorem denseAt9175040 : denseFastChecked 9175040 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
