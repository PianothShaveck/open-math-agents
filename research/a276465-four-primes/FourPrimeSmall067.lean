import FourPrimeSmall067Seed00
import FourPrimeSmall067Seed05
import FourPrimeSmall067Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_67 : StartCertified 67 :=
  startCertified_of_seeds [
    seed_67_0,
    seed_67_1,
    seed_67_2,
    seed_67_3,
    seed_67_4,
    seed_67_5,
    seed_67_6,
    seed_67_7,
    seed_67_8,
    seed_67_9,
    seed_67_10,
    seed_67_11,
    seed_67_12,
    seed_67_13,
    seed_67_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
