import FourPrimeSmall053Seed00
import FourPrimeSmall053Seed05
import FourPrimeSmall053Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_53 : StartCertified 53 :=
  startCertified_of_seeds [
    seed_53_0,
    seed_53_1,
    seed_53_2,
    seed_53_3,
    seed_53_4,
    seed_53_5,
    seed_53_6,
    seed_53_7,
    seed_53_8,
    seed_53_9,
    seed_53_10,
    seed_53_11,
    seed_53_12,
    seed_53_13,
    seed_53_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
