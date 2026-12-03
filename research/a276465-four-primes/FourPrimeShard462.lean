import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_462 : checkedPrimes 462 2 = true := by
  decide +kernel

private theorem check_464 : checkedPrimes 464 2 = true := by
  decide +kernel

private theorem check_466 : checkedPrimes 466 2 = true := by
  decide +kernel

private theorem check_468 : checkedPrimes 468 2 = true := by
  decide +kernel

private theorem check_470 : checkedPrimes 470 2 = true := by
  decide +kernel

private theorem check_472 : checkedPrimes 472 2 = true := by
  decide +kernel

private theorem check_474 : checkedPrimes 474 2 = true := by
  decide +kernel

private theorem check_476 : checkedPrimes 476 2 = true := by
  decide +kernel

private theorem check_478 : checkedPrimes 478 2 = true := by
  decide +kernel

private theorem check_480 : checkedPrimes 480 2 = true := by
  decide +kernel

private theorem check_482 : checkedPrimes 482 2 = true := by
  decide +kernel

private theorem check_484 : checkedPrimes 484 2 = true := by
  decide +kernel

private theorem check_486 : checkedPrimes 486 2 = true := by
  decide +kernel

private theorem check_488 : checkedPrimes 488 2 = true := by
  decide +kernel

private theorem check_490 : checkedPrimes 490 2 = true := by
  decide +kernel

private theorem check_492 : checkedPrimes 492 2 = true := by
  decide +kernel

private theorem check_494 : checkedPrimes 494 2 = true := by
  decide +kernel

private theorem check_496 : checkedPrimes 496 2 = true := by
  decide +kernel

private theorem check_498 : checkedPrimes 498 2 = true := by
  decide +kernel

private theorem check_500 : checkedPrimes 500 1 = true := by
  decide +kernel

theorem range_462 : CertifiedRange 462 501 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_462)
    (certifiedRange_of_check check_464))
    (certifiedRange_join
    (certifiedRange_of_check check_466)
    (certifiedRange_join
    (certifiedRange_of_check check_468)
    (certifiedRange_of_check check_470))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_472)
    (certifiedRange_of_check check_474))
    (certifiedRange_join
    (certifiedRange_of_check check_476)
    (certifiedRange_join
    (certifiedRange_of_check check_478)
    (certifiedRange_of_check check_480)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_482)
    (certifiedRange_of_check check_484))
    (certifiedRange_join
    (certifiedRange_of_check check_486)
    (certifiedRange_join
    (certifiedRange_of_check check_488)
    (certifiedRange_of_check check_490))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_492)
    (certifiedRange_of_check check_494))
    (certifiedRange_join
    (certifiedRange_of_check check_496)
    (certifiedRange_join
    (certifiedRange_of_check check_498)
    (certifiedRange_of_check check_500))))))

end DivisorDecimalScreen.FourPrimeInterval
