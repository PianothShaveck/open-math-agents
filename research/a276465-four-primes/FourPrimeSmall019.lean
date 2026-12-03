import FourPrimeSmall019Seed00
import FourPrimeSmall019Seed05
import FourPrimeSmall019Seed10
import FourPrimeSmall019Seed15
import FourPrimeSmall019Seed20
import FourPrimeSmall019Seed25

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_19 : StartCertified 19 :=
  startCertified_of_seeds [
    seed_19_0,
    seed_19_1,
    seed_19_2,
    seed_19_3,
    seed_19_4,
    seed_19_5,
    seed_19_6,
    seed_19_7,
    seed_19_8,
    seed_19_9,
    seed_19_10,
    seed_19_11,
    seed_19_12,
    seed_19_13,
    seed_19_14,
    seed_19_15,
    seed_19_16,
    seed_19_17,
    seed_19_18,
    seed_19_19,
    seed_19_20,
    seed_19_21,
    seed_19_22,
    seed_19_23,
    seed_19_24,
    seed_19_25,
    seed_19_26,
    seed_19_27,
    seed_19_28,
    seed_19_29] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
