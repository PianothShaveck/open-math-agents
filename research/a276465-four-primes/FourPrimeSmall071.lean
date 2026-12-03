import FourPrimeSmall071Seed00
import FourPrimeSmall071Seed05
import FourPrimeSmall071Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_71 : StartCertified 71 :=
  startCertified_of_seeds [
    seed_71_0,
    seed_71_1,
    seed_71_2,
    seed_71_3,
    seed_71_4,
    seed_71_5,
    seed_71_6,
    seed_71_7,
    seed_71_8,
    seed_71_9,
    seed_71_10,
    seed_71_11,
    seed_71_12,
    seed_71_13,
    seed_71_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
