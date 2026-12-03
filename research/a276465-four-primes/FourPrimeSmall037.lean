import FourPrimeSmall037Seed00
import FourPrimeSmall037Seed05
import FourPrimeSmall037Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_37 : StartCertified 37 :=
  startCertified_of_seeds [
    seed_37_0,
    seed_37_1,
    seed_37_2,
    seed_37_3,
    seed_37_4,
    seed_37_5,
    seed_37_6,
    seed_37_7,
    seed_37_8,
    seed_37_9,
    seed_37_10,
    seed_37_11,
    seed_37_12,
    seed_37_13,
    seed_37_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
