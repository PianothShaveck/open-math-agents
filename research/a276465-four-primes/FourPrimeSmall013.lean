import FourPrimeSmall013Seed00
import FourPrimeSmall013Seed05
import FourPrimeSmall013Seed10
import FourPrimeSmall013Seed15
import FourPrimeSmall013Seed20
import FourPrimeSmall013Seed25

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_13 : StartCertified 13 :=
  startCertified_of_seeds [
    seed_13_0,
    seed_13_1,
    seed_13_2,
    seed_13_3,
    seed_13_4,
    seed_13_5,
    seed_13_6,
    seed_13_7,
    seed_13_8,
    seed_13_9,
    seed_13_10,
    seed_13_11,
    seed_13_12,
    seed_13_13,
    seed_13_14,
    seed_13_15,
    seed_13_16,
    seed_13_17,
    seed_13_18,
    seed_13_19,
    seed_13_20,
    seed_13_21,
    seed_13_22,
    seed_13_23,
    seed_13_24,
    seed_13_25,
    seed_13_26,
    seed_13_27,
    seed_13_28,
    seed_13_29] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
