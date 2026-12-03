import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated521
import FourPrimeIsolated541

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_501 : checkedPrimes 501 2 = true := by
  decide +kernel

private theorem check_503 : checkedPrimes 503 2 = true := by
  decide +kernel

private theorem check_505 : checkedPrimes 505 2 = true := by
  decide +kernel

private theorem check_507 : checkedPrimes 507 2 = true := by
  decide +kernel

private theorem check_509 : checkedPrimes 509 2 = true := by
  decide +kernel

private theorem check_511 : checkedPrimes 511 2 = true := by
  decide +kernel

private theorem check_513 : checkedPrimes 513 2 = true := by
  decide +kernel

private theorem check_515 : checkedPrimes 515 2 = true := by
  decide +kernel

private theorem check_517 : checkedPrimes 517 2 = true := by
  decide +kernel

private theorem check_519 : checkedPrimes 519 2 = true := by
  decide +kernel

private theorem check_521 : CertifiedRange 521 523 := by
  apply certifiedRange_of_prime_list (ps := [521]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_521

private theorem check_523 : checkedPrimes 523 2 = true := by
  decide +kernel

private theorem check_525 : checkedPrimes 525 2 = true := by
  decide +kernel

private theorem check_527 : checkedPrimes 527 2 = true := by
  decide +kernel

private theorem check_529 : checkedPrimes 529 2 = true := by
  decide +kernel

private theorem check_531 : checkedPrimes 531 2 = true := by
  decide +kernel

private theorem check_533 : checkedPrimes 533 2 = true := by
  decide +kernel

private theorem check_535 : checkedPrimes 535 2 = true := by
  decide +kernel

private theorem check_537 : checkedPrimes 537 2 = true := by
  decide +kernel

private theorem check_539 : checkedPrimes 539 2 = true := by
  decide +kernel

private theorem check_541 : CertifiedRange 541 543 := by
  apply certifiedRange_of_prime_list (ps := [541]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_541

private theorem check_543 : checkedPrimes 543 2 = true := by
  decide +kernel

private theorem check_545 : checkedPrimes 545 2 = true := by
  decide +kernel

private theorem check_547 : checkedPrimes 547 2 = true := by
  decide +kernel

private theorem check_549 : checkedPrimes 549 2 = true := by
  decide +kernel

theorem range_501 : CertifiedRange 501 551 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_501)
    (certifiedRange_join
    (certifiedRange_of_check check_503)
    (certifiedRange_of_check check_505)))
    (certifiedRange_join
    (certifiedRange_of_check check_507)
    (certifiedRange_join
    (certifiedRange_of_check check_509)
    (certifiedRange_of_check check_511))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_513)
    (certifiedRange_join
    (certifiedRange_of_check check_515)
    (certifiedRange_of_check check_517)))
    (certifiedRange_join
    (certifiedRange_of_check check_519)
    (certifiedRange_join
    check_521
    (certifiedRange_of_check check_523)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_525)
    (certifiedRange_join
    (certifiedRange_of_check check_527)
    (certifiedRange_of_check check_529)))
    (certifiedRange_join
    (certifiedRange_of_check check_531)
    (certifiedRange_join
    (certifiedRange_of_check check_533)
    (certifiedRange_of_check check_535))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_537)
    (certifiedRange_join
    (certifiedRange_of_check check_539)
    check_541))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_543)
    (certifiedRange_of_check check_545))
    (certifiedRange_join
    (certifiedRange_of_check check_547)
    (certifiedRange_of_check check_549))))))

end DivisorDecimalScreen.FourPrimeInterval
