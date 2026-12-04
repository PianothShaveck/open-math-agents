import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt9437184 : denseFastChecked 9437184 262144 = true := by
  decide +kernel

theorem denseAt9699328 : denseFastChecked 9699328 262144 = true := by
  decide +kernel

theorem denseAt9961472 : denseFastChecked 9961472 262144 = true := by
  decide +kernel

theorem denseAt10223616 : denseFastChecked 10223616 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
