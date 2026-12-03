import FourPrimeSmall041Seed00
import FourPrimeSmall041Seed05
import FourPrimeSmall041Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_41 : StartCertified 41 :=
  startCertified_of_seeds [
    seed_41_0,
    seed_41_1,
    seed_41_2,
    seed_41_3,
    seed_41_4,
    seed_41_5,
    seed_41_6,
    seed_41_7,
    seed_41_8,
    seed_41_9,
    seed_41_10,
    seed_41_11,
    seed_41_12,
    seed_41_13,
    seed_41_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
