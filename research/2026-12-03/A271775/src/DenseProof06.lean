import DenseFast

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem denseAt6291456 : denseFastChecked 6291456 262144 = true := by
  decide +kernel

theorem denseAt6553600 : denseFastChecked 6553600 262144 = true := by
  decide +kernel

theorem denseAt6815744 : denseFastChecked 6815744 262144 = true := by
  decide +kernel

theorem denseAt7077888 : denseFastChecked 7077888 262144 = true := by
  decide +kernel

end A271775MultiplicityBits
