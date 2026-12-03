import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated631

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_601 : checkedPrimes 601 2 = true := by
  decide +kernel

private theorem check_603 : checkedPrimes 603 2 = true := by
  decide +kernel

private theorem check_605 : checkedPrimes 605 2 = true := by
  decide +kernel

private theorem check_607 : checkedPrimes 607 2 = true := by
  decide +kernel

private theorem check_609 : checkedPrimes 609 2 = true := by
  decide +kernel

private theorem check_611 : checkedPrimes 611 2 = true := by
  decide +kernel

private theorem check_613 : checkedPrimes 613 2 = true := by
  decide +kernel

private theorem check_615 : checkedPrimes 615 2 = true := by
  decide +kernel

private theorem check_617 : checkedPrimes 617 2 = true := by
  decide +kernel

private theorem check_619 : checkedPrimes 619 2 = true := by
  decide +kernel

private theorem check_621 : checkedPrimes 621 2 = true := by
  decide +kernel

private theorem check_623 : checkedPrimes 623 2 = true := by
  decide +kernel

private theorem check_625 : checkedPrimes 625 2 = true := by
  decide +kernel

private theorem check_627 : checkedPrimes 627 2 = true := by
  decide +kernel

private theorem check_629 : checkedPrimes 629 2 = true := by
  decide +kernel

private theorem check_631 : CertifiedRange 631 633 := by
  apply certifiedRange_of_prime_list (ps := [631]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_631

private theorem check_633 : checkedPrimes 633 2 = true := by
  decide +kernel

private theorem check_635 : checkedPrimes 635 2 = true := by
  decide +kernel

private theorem check_637 : checkedPrimes 637 2 = true := by
  decide +kernel

private theorem check_639 : checkedPrimes 639 2 = true := by
  decide +kernel

theorem range_601 : CertifiedRange 601 641 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_601)
    (certifiedRange_of_check check_603))
    (certifiedRange_join
    (certifiedRange_of_check check_605)
    (certifiedRange_join
    (certifiedRange_of_check check_607)
    (certifiedRange_of_check check_609))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_611)
    (certifiedRange_of_check check_613))
    (certifiedRange_join
    (certifiedRange_of_check check_615)
    (certifiedRange_join
    (certifiedRange_of_check check_617)
    (certifiedRange_of_check check_619)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_621)
    (certifiedRange_of_check check_623))
    (certifiedRange_join
    (certifiedRange_of_check check_625)
    (certifiedRange_join
    (certifiedRange_of_check check_627)
    (certifiedRange_of_check check_629))))
    (certifiedRange_join
    (certifiedRange_join
    check_631
    (certifiedRange_of_check check_633))
    (certifiedRange_join
    (certifiedRange_of_check check_635)
    (certifiedRange_join
    (certifiedRange_of_check check_637)
    (certifiedRange_of_check check_639))))))

end DivisorDecimalScreen.FourPrimeInterval
