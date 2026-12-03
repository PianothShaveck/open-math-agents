import FourPrimeSmall047Seed00
import FourPrimeSmall047Seed05
import FourPrimeSmall047Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_47 : StartCertified 47 :=
  startCertified_of_seeds [
    seed_47_0,
    seed_47_1,
    seed_47_2,
    seed_47_3,
    seed_47_4,
    seed_47_5,
    seed_47_6,
    seed_47_7,
    seed_47_8,
    seed_47_9,
    seed_47_10,
    seed_47_11,
    seed_47_12,
    seed_47_13,
    seed_47_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
