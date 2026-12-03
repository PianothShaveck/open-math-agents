import FourPrimeSmall097Seed00
import FourPrimeSmall097Seed05
import FourPrimeSmall097Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_97 : StartCertified 97 :=
  startCertified_of_seeds [
    seed_97_0,
    seed_97_1,
    seed_97_2,
    seed_97_3,
    seed_97_4,
    seed_97_5,
    seed_97_6,
    seed_97_7,
    seed_97_8,
    seed_97_9,
    seed_97_10,
    seed_97_11,
    seed_97_12,
    seed_97_13,
    seed_97_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
