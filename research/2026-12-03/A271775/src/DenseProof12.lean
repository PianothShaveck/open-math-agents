import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt12582912 : denseFastChecked 12582912 262144 = true := by
  decide +kernel

theorem denseAt12845056 : denseFastChecked 12845056 262144 = true := by
  decide +kernel

theorem denseAt13107200 : denseFastChecked 13107200 262144 = true := by
  decide +kernel

theorem denseAt13369344 : denseFastChecked 13369344 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
