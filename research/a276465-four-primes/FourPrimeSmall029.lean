import FourPrimeSmall029Seed00
import FourPrimeSmall029Seed05
import FourPrimeSmall029Seed10
import FourPrimeSmall029Seed15
import FourPrimeSmall029Seed20
import FourPrimeSmall029Seed25

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_29 : StartCertified 29 :=
  startCertified_of_seeds [
    seed_29_0,
    seed_29_1,
    seed_29_2,
    seed_29_3,
    seed_29_4,
    seed_29_5,
    seed_29_6,
    seed_29_7,
    seed_29_8,
    seed_29_9,
    seed_29_10,
    seed_29_11,
    seed_29_12,
    seed_29_13,
    seed_29_14,
    seed_29_15,
    seed_29_16,
    seed_29_17,
    seed_29_18,
    seed_29_19,
    seed_29_20,
    seed_29_21,
    seed_29_22,
    seed_29_23,
    seed_29_24,
    seed_29_25,
    seed_29_26,
    seed_29_27,
    seed_29_28,
    seed_29_29] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
