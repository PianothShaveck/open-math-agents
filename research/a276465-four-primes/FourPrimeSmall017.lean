import FourPrimeSmall017Seed00
import FourPrimeSmall017Seed05
import FourPrimeSmall017Seed10
import FourPrimeSmall017Seed15
import FourPrimeSmall017Seed20
import FourPrimeSmall017Seed25

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_17 : StartCertified 17 :=
  startCertified_of_seeds [
    seed_17_0,
    seed_17_1,
    seed_17_2,
    seed_17_3,
    seed_17_4,
    seed_17_5,
    seed_17_6,
    seed_17_7,
    seed_17_8,
    seed_17_9,
    seed_17_10,
    seed_17_11,
    seed_17_12,
    seed_17_13,
    seed_17_14,
    seed_17_15,
    seed_17_16,
    seed_17_17,
    seed_17_18,
    seed_17_19,
    seed_17_20,
    seed_17_21,
    seed_17_22,
    seed_17_23,
    seed_17_24,
    seed_17_25,
    seed_17_26,
    seed_17_27,
    seed_17_28,
    seed_17_29] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
