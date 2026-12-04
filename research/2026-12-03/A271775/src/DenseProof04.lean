import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt4194304 : denseFastChecked 4194304 262144 = true := by
  decide +kernel

theorem denseAt4456448 : denseFastChecked 4456448 262144 = true := by
  decide +kernel

theorem denseAt4718592 : denseFastChecked 4718592 262144 = true := by
  decide +kernel

theorem denseAt4980736 : denseFastChecked 4980736 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
