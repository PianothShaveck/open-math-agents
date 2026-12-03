import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated571

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_551 : checkedPrimes 551 2 = true := by
  decide +kernel

private theorem check_553 : checkedPrimes 553 2 = true := by
  decide +kernel

private theorem check_555 : checkedPrimes 555 2 = true := by
  decide +kernel

private theorem check_557 : checkedPrimes 557 2 = true := by
  decide +kernel

private theorem check_559 : checkedPrimes 559 2 = true := by
  decide +kernel

private theorem check_561 : checkedPrimes 561 2 = true := by
  decide +kernel

private theorem check_563 : checkedPrimes 563 2 = true := by
  decide +kernel

private theorem check_565 : checkedPrimes 565 2 = true := by
  decide +kernel

private theorem check_567 : checkedPrimes 567 2 = true := by
  decide +kernel

private theorem check_569 : checkedPrimes 569 2 = true := by
  decide +kernel

private theorem check_571 : CertifiedRange 571 573 := by
  apply certifiedRange_of_prime_list (ps := [571]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_571

private theorem check_573 : checkedPrimes 573 2 = true := by
  decide +kernel

private theorem check_575 : checkedPrimes 575 2 = true := by
  decide +kernel

private theorem check_577 : checkedPrimes 577 2 = true := by
  decide +kernel

private theorem check_579 : checkedPrimes 579 2 = true := by
  decide +kernel

private theorem check_581 : checkedPrimes 581 2 = true := by
  decide +kernel

private theorem check_583 : checkedPrimes 583 2 = true := by
  decide +kernel

private theorem check_585 : checkedPrimes 585 2 = true := by
  decide +kernel

private theorem check_587 : checkedPrimes 587 2 = true := by
  decide +kernel

private theorem check_589 : checkedPrimes 589 2 = true := by
  decide +kernel

private theorem check_591 : checkedPrimes 591 2 = true := by
  decide +kernel

private theorem check_593 : checkedPrimes 593 2 = true := by
  decide +kernel

private theorem check_595 : checkedPrimes 595 2 = true := by
  decide +kernel

private theorem check_597 : checkedPrimes 597 2 = true := by
  decide +kernel

private theorem check_599 : checkedPrimes 599 2 = true := by
  decide +kernel

theorem range_551 : CertifiedRange 551 601 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_551)
    (certifiedRange_join
    (certifiedRange_of_check check_553)
    (certifiedRange_of_check check_555)))
    (certifiedRange_join
    (certifiedRange_of_check check_557)
    (certifiedRange_join
    (certifiedRange_of_check check_559)
    (certifiedRange_of_check check_561))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_563)
    (certifiedRange_join
    (certifiedRange_of_check check_565)
    (certifiedRange_of_check check_567)))
    (certifiedRange_join
    (certifiedRange_of_check check_569)
    (certifiedRange_join
    check_571
    (certifiedRange_of_check check_573)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_575)
    (certifiedRange_join
    (certifiedRange_of_check check_577)
    (certifiedRange_of_check check_579)))
    (certifiedRange_join
    (certifiedRange_of_check check_581)
    (certifiedRange_join
    (certifiedRange_of_check check_583)
    (certifiedRange_of_check check_585))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_587)
    (certifiedRange_join
    (certifiedRange_of_check check_589)
    (certifiedRange_of_check check_591)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_593)
    (certifiedRange_of_check check_595))
    (certifiedRange_join
    (certifiedRange_of_check check_597)
    (certifiedRange_of_check check_599))))))

end DivisorDecimalScreen.FourPrimeInterval
