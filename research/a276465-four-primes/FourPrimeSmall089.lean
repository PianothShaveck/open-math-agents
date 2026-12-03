import FourPrimeSmall089Seed00
import FourPrimeSmall089Seed05
import FourPrimeSmall089Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_89 : StartCertified 89 :=
  startCertified_of_seeds [
    seed_89_0,
    seed_89_1,
    seed_89_2,
    seed_89_3,
    seed_89_4,
    seed_89_5,
    seed_89_6,
    seed_89_7,
    seed_89_8,
    seed_89_9,
    seed_89_10,
    seed_89_11,
    seed_89_12,
    seed_89_13,
    seed_89_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
