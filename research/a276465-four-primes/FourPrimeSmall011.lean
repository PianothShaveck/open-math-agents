import FourPrimeSmall011Seed00
import FourPrimeSmall011Seed05
import FourPrimeSmall011Seed10
import FourPrimeSmall011Seed15
import FourPrimeSmall011Seed20
import FourPrimeSmall011Seed25

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_11 : StartCertified 11 :=
  startCertified_of_seeds [
    seed_11_0,
    seed_11_1,
    seed_11_2,
    seed_11_3,
    seed_11_4,
    seed_11_5,
    seed_11_6,
    seed_11_7,
    seed_11_8,
    seed_11_9,
    seed_11_10,
    seed_11_11,
    seed_11_12,
    seed_11_13,
    seed_11_14,
    seed_11_15,
    seed_11_16,
    seed_11_17,
    seed_11_18,
    seed_11_19,
    seed_11_20,
    seed_11_21,
    seed_11_22,
    seed_11_23,
    seed_11_24,
    seed_11_25,
    seed_11_26,
    seed_11_27,
    seed_11_28,
    seed_11_29] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
