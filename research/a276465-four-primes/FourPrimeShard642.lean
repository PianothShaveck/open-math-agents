import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated661

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_642 : checkedPrimes 642 2 = true := by
  decide +kernel

private theorem check_644 : checkedPrimes 644 2 = true := by
  decide +kernel

private theorem check_646 : checkedPrimes 646 2 = true := by
  decide +kernel

private theorem check_648 : checkedPrimes 648 2 = true := by
  decide +kernel

private theorem check_650 : checkedPrimes 650 2 = true := by
  decide +kernel

private theorem check_652 : checkedPrimes 652 2 = true := by
  decide +kernel

private theorem check_654 : checkedPrimes 654 2 = true := by
  decide +kernel

private theorem check_656 : checkedPrimes 656 2 = true := by
  decide +kernel

private theorem check_658 : checkedPrimes 658 2 = true := by
  decide +kernel

private theorem check_660 : CertifiedRange 660 662 := by
  apply certifiedRange_of_prime_list (ps := [661]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_661

private theorem check_662 : checkedPrimes 662 2 = true := by
  decide +kernel

private theorem check_664 : checkedPrimes 664 2 = true := by
  decide +kernel

private theorem check_666 : checkedPrimes 666 2 = true := by
  decide +kernel

private theorem check_668 : checkedPrimes 668 2 = true := by
  decide +kernel

private theorem check_670 : checkedPrimes 670 2 = true := by
  decide +kernel

private theorem check_672 : checkedPrimes 672 2 = true := by
  decide +kernel

private theorem check_674 : checkedPrimes 674 2 = true := by
  decide +kernel

private theorem check_676 : checkedPrimes 676 2 = true := by
  decide +kernel

private theorem check_678 : checkedPrimes 678 2 = true := by
  decide +kernel

private theorem check_680 : checkedPrimes 680 2 = true := by
  decide +kernel

private theorem check_682 : checkedPrimes 682 2 = true := by
  decide +kernel

private theorem check_684 : checkedPrimes 684 2 = true := by
  decide +kernel

private theorem check_686 : checkedPrimes 686 2 = true := by
  decide +kernel

private theorem check_688 : checkedPrimes 688 2 = true := by
  decide +kernel

private theorem check_690 : checkedPrimes 690 2 = true := by
  decide +kernel

private theorem check_692 : checkedPrimes 692 2 = true := by
  decide +kernel

private theorem check_694 : checkedPrimes 694 2 = true := by
  decide +kernel

private theorem check_696 : checkedPrimes 696 2 = true := by
  decide +kernel

private theorem check_698 : checkedPrimes 698 2 = true := by
  decide +kernel

private theorem check_700 : checkedPrimes 700 1 = true := by
  decide +kernel

theorem range_642 : CertifiedRange 642 701 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_642)
    (certifiedRange_join
    (certifiedRange_of_check check_644)
    (certifiedRange_of_check check_646)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_648)
    (certifiedRange_of_check check_650))
    (certifiedRange_join
    (certifiedRange_of_check check_652)
    (certifiedRange_of_check check_654))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_656)
    (certifiedRange_of_check check_658))
    (certifiedRange_join
    check_660
    (certifiedRange_of_check check_662)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_664)
    (certifiedRange_of_check check_666))
    (certifiedRange_join
    (certifiedRange_of_check check_668)
    (certifiedRange_of_check check_670)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_672)
    (certifiedRange_join
    (certifiedRange_of_check check_674)
    (certifiedRange_of_check check_676)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_678)
    (certifiedRange_of_check check_680))
    (certifiedRange_join
    (certifiedRange_of_check check_682)
    (certifiedRange_of_check check_684))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_686)
    (certifiedRange_of_check check_688))
    (certifiedRange_join
    (certifiedRange_of_check check_690)
    (certifiedRange_of_check check_692)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_694)
    (certifiedRange_of_check check_696))
    (certifiedRange_join
    (certifiedRange_of_check check_698)
    (certifiedRange_of_check check_700))))))

end DivisorDecimalScreen.FourPrimeInterval
