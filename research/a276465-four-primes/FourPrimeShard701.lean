import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_701 : checkedPrimes 701 2 = true := by
  decide +kernel

private theorem check_703 : checkedPrimes 703 2 = true := by
  decide +kernel

private theorem check_705 : checkedPrimes 705 2 = true := by
  decide +kernel

private theorem check_707 : checkedPrimes 707 2 = true := by
  decide +kernel

private theorem check_709 : checkedPrimes 709 2 = true := by
  decide +kernel

private theorem check_711 : checkedPrimes 711 2 = true := by
  decide +kernel

private theorem check_713 : checkedPrimes 713 2 = true := by
  decide +kernel

private theorem check_715 : checkedPrimes 715 2 = true := by
  decide +kernel

private theorem check_717 : checkedPrimes 717 2 = true := by
  decide +kernel

private theorem check_719 : checkedPrimes 719 2 = true := by
  decide +kernel

private theorem check_721 : checkedPrimes 721 2 = true := by
  decide +kernel

private theorem check_723 : checkedPrimes 723 2 = true := by
  decide +kernel

private theorem check_725 : checkedPrimes 725 2 = true := by
  decide +kernel

private theorem check_727 : checkedPrimes 727 2 = true := by
  decide +kernel

private theorem check_729 : checkedPrimes 729 2 = true := by
  decide +kernel

private theorem check_731 : checkedPrimes 731 2 = true := by
  decide +kernel

private theorem check_733 : checkedPrimes 733 2 = true := by
  decide +kernel

private theorem check_735 : checkedPrimes 735 2 = true := by
  decide +kernel

private theorem check_737 : checkedPrimes 737 2 = true := by
  decide +kernel

private theorem check_739 : checkedPrimes 739 2 = true := by
  decide +kernel

private theorem check_741 : checkedPrimes 741 2 = true := by
  decide +kernel

private theorem check_743 : checkedPrimes 743 2 = true := by
  decide +kernel

private theorem check_745 : checkedPrimes 745 2 = true := by
  decide +kernel

private theorem check_747 : checkedPrimes 747 2 = true := by
  decide +kernel

private theorem check_749 : checkedPrimes 749 2 = true := by
  decide +kernel

theorem range_701 : CertifiedRange 701 751 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_701)
    (certifiedRange_join
    (certifiedRange_of_check check_703)
    (certifiedRange_of_check check_705)))
    (certifiedRange_join
    (certifiedRange_of_check check_707)
    (certifiedRange_join
    (certifiedRange_of_check check_709)
    (certifiedRange_of_check check_711))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_713)
    (certifiedRange_join
    (certifiedRange_of_check check_715)
    (certifiedRange_of_check check_717)))
    (certifiedRange_join
    (certifiedRange_of_check check_719)
    (certifiedRange_join
    (certifiedRange_of_check check_721)
    (certifiedRange_of_check check_723)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_725)
    (certifiedRange_join
    (certifiedRange_of_check check_727)
    (certifiedRange_of_check check_729)))
    (certifiedRange_join
    (certifiedRange_of_check check_731)
    (certifiedRange_join
    (certifiedRange_of_check check_733)
    (certifiedRange_of_check check_735))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_737)
    (certifiedRange_join
    (certifiedRange_of_check check_739)
    (certifiedRange_of_check check_741)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_743)
    (certifiedRange_of_check check_745))
    (certifiedRange_join
    (certifiedRange_of_check check_747)
    (certifiedRange_of_check check_749))))))

end DivisorDecimalScreen.FourPrimeInterval
