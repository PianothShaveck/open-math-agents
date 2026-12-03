import FourPrimeSmall059Seed00
import FourPrimeSmall059Seed05
import FourPrimeSmall059Seed10

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem small_59 : StartCertified 59 :=
  startCertified_of_seeds [
    seed_59_0,
    seed_59_1,
    seed_59_2,
    seed_59_3,
    seed_59_4,
    seed_59_5,
    seed_59_6,
    seed_59_7,
    seed_59_8,
    seed_59_9,
    seed_59_10,
    seed_59_11,
    seed_59_12,
    seed_59_13,
    seed_59_14] (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
