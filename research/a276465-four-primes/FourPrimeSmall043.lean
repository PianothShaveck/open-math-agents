import FourPrimeSmall043Seed00
import FourPrimeSmall043Seed05
import FourPrimeSmall043Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_43 : StartCertified 43 :=
  startCertified_of_seeds [
    seed_43_0,
    seed_43_1,
    seed_43_2,
    seed_43_3,
    seed_43_4,
    seed_43_5,
    seed_43_6,
    seed_43_7,
    seed_43_8,
    seed_43_9,
    seed_43_10,
    seed_43_11,
    seed_43_12,
    seed_43_13,
    seed_43_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
