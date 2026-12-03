import FourPrimeSmall061Seed00
import FourPrimeSmall061Seed05
import FourPrimeSmall061Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_61 : StartCertified 61 :=
  startCertified_of_seeds [
    seed_61_0,
    seed_61_1,
    seed_61_2,
    seed_61_3,
    seed_61_4,
    seed_61_5,
    seed_61_6,
    seed_61_7,
    seed_61_8,
    seed_61_9,
    seed_61_10,
    seed_61_11,
    seed_61_12,
    seed_61_13,
    seed_61_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
