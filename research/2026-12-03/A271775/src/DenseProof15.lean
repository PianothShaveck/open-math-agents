import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt15728640 : denseFastChecked 15728640 262144 = true := by
  decide +kernel

theorem denseAt15990784 : denseFastChecked 15990784 9216 = true := by
  decide +kernel

end A271775MultiplicityBits
