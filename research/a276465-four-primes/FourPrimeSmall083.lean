import FourPrimeSmall083Seed00
import FourPrimeSmall083Seed05
import FourPrimeSmall083Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_83 : StartCertified 83 :=
  startCertified_of_seeds [
    seed_83_0,
    seed_83_1,
    seed_83_2,
    seed_83_3,
    seed_83_4,
    seed_83_5,
    seed_83_6,
    seed_83_7,
    seed_83_8,
    seed_83_9,
    seed_83_10,
    seed_83_11,
    seed_83_12,
    seed_83_13,
    seed_83_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
