import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_451 : checkedPrimes 451 2 = true := by
  decide +kernel

private theorem check_453 : checkedPrimes 453 2 = true := by
  decide +kernel

private theorem check_455 : checkedPrimes 455 2 = true := by
  decide +kernel

private theorem check_457 : checkedPrimes 457 2 = true := by
  decide +kernel

private theorem check_459 : checkedPrimes 459 2 = true := by
  decide +kernel

theorem range_451 : CertifiedRange 451 461 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_451)
    (certifiedRange_of_check check_453))
    (certifiedRange_join
    (certifiedRange_of_check check_455)
    (certifiedRange_join
    (certifiedRange_of_check check_457)
    (certifiedRange_of_check check_459))))

end DivisorDecimalScreen.FourPrimeInterval
