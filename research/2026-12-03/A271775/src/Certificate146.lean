import Coverage

namespace A271775MultiplicityBits

set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem check231_64_0 : checkRange 231 64 pairsInput231 0 50556 = true := by
  decide +kernel

theorem check231_226_0 : checkRange 231 226 pairsInput231 0 50556 = true := by
  decide +kernel

theorem check231_144_0 : checkRange 231 144 pairsInput231 0 43711 = true := by
  decide +kernel

theorem check231_85_0 : checkRange 231 85 pairsInput231 0 42876 = true := by
  decide +kernel


end A271775MultiplicityBits
