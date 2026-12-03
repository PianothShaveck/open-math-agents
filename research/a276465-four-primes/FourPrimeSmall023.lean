import FourPrimeSmall023Seed00
import FourPrimeSmall023Seed05
import FourPrimeSmall023Seed10
import FourPrimeSmall023Seed15
import FourPrimeSmall023Seed20
import FourPrimeSmall023Seed25

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_23 : StartCertified 23 :=
  startCertified_of_seeds [
    seed_23_0,
    seed_23_1,
    seed_23_2,
    seed_23_3,
    seed_23_4,
    seed_23_5,
    seed_23_6,
    seed_23_7,
    seed_23_8,
    seed_23_9,
    seed_23_10,
    seed_23_11,
    seed_23_12,
    seed_23_13,
    seed_23_14,
    seed_23_15,
    seed_23_16,
    seed_23_17,
    seed_23_18,
    seed_23_19,
    seed_23_20,
    seed_23_21,
    seed_23_22,
    seed_23_23,
    seed_23_24,
    seed_23_25,
    seed_23_26,
    seed_23_27,
    seed_23_28,
    seed_23_29] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
