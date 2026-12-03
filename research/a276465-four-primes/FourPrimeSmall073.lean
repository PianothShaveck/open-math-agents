import FourPrimeSmall073Seed00
import FourPrimeSmall073Seed05
import FourPrimeSmall073Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_73 : StartCertified 73 :=
  startCertified_of_seeds [
    seed_73_0,
    seed_73_1,
    seed_73_2,
    seed_73_3,
    seed_73_4,
    seed_73_5,
    seed_73_6,
    seed_73_7,
    seed_73_8,
    seed_73_9,
    seed_73_10,
    seed_73_11,
    seed_73_12,
    seed_73_13,
    seed_73_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
