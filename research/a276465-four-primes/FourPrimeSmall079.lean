import FourPrimeSmall079Seed00
import FourPrimeSmall079Seed05
import FourPrimeSmall079Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_79 : StartCertified 79 :=
  startCertified_of_seeds [
    seed_79_0,
    seed_79_1,
    seed_79_2,
    seed_79_3,
    seed_79_4,
    seed_79_5,
    seed_79_6,
    seed_79_7,
    seed_79_8,
    seed_79_9,
    seed_79_10,
    seed_79_11,
    seed_79_12,
    seed_79_13,
    seed_79_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
