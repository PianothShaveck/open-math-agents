import FourPrimeSmall031Seed00
import FourPrimeSmall031Seed05
import FourPrimeSmall031Seed10
import FourPrimeSmall031Seed15
import FourPrimeSmall031Seed20
import FourPrimeSmall031Seed25

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_31 : StartCertified 31 :=
  startCertified_of_seeds [
    seed_31_0,
    seed_31_1,
    seed_31_2,
    seed_31_3,
    seed_31_4,
    seed_31_5,
    seed_31_6,
    seed_31_7,
    seed_31_8,
    seed_31_9,
    seed_31_10,
    seed_31_11,
    seed_31_12,
    seed_31_13,
    seed_31_14,
    seed_31_15,
    seed_31_16,
    seed_31_17,
    seed_31_18,
    seed_31_19,
    seed_31_20,
    seed_31_21,
    seed_31_22,
    seed_31_23,
    seed_31_24,
    seed_31_25,
    seed_31_26,
    seed_31_27,
    seed_31_28,
    seed_31_29] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
