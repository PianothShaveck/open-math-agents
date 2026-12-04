import TightCoverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem tightCheck231_186_262144 : tightRange 231 186 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem tightCheck231_201_262144 : tightRange 231 201 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem tightCheck231_207_262144 : tightRange 231 207 pairsInput231 262144 262144 = true := by
  decide +kernel

theorem tightCheck231_210_262144 : tightRange 231 210 pairsInput231 262144 262144 = true := by
  decide +kernel


end A271775MultiplicityBits
