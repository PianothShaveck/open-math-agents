import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt14680064 : denseFastChecked 14680064 262144 = true := by
  decide +kernel

theorem denseAt14942208 : denseFastChecked 14942208 262144 = true := by
  decide +kernel

theorem denseAt15204352 : denseFastChecked 15204352 262144 = true := by
  decide +kernel

theorem denseAt15466496 : denseFastChecked 15466496 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
