import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated761

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_752 : checkedPrimes 752 2 = true := by
  decide +kernel

private theorem check_754 : checkedPrimes 754 2 = true := by
  decide +kernel

private theorem check_756 : checkedPrimes 756 2 = true := by
  decide +kernel

private theorem check_758 : checkedPrimes 758 2 = true := by
  decide +kernel

private theorem check_760 : CertifiedRange 760 762 := by
  apply certifiedRange_of_prime_list (ps := [761]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_761

private theorem check_762 : checkedPrimes 762 2 = true := by
  decide +kernel

private theorem check_764 : checkedPrimes 764 2 = true := by
  decide +kernel

private theorem check_766 : checkedPrimes 766 2 = true := by
  decide +kernel

private theorem check_768 : checkedPrimes 768 2 = true := by
  decide +kernel

private theorem check_770 : checkedPrimes 770 2 = true := by
  decide +kernel

private theorem check_772 : checkedPrimes 772 2 = true := by
  decide +kernel

private theorem check_774 : checkedPrimes 774 2 = true := by
  decide +kernel

private theorem check_776 : checkedPrimes 776 2 = true := by
  decide +kernel

private theorem check_778 : checkedPrimes 778 2 = true := by
  decide +kernel

private theorem check_780 : checkedPrimes 780 2 = true := by
  decide +kernel

private theorem check_782 : checkedPrimes 782 2 = true := by
  decide +kernel

private theorem check_784 : checkedPrimes 784 2 = true := by
  decide +kernel

private theorem check_786 : checkedPrimes 786 2 = true := by
  decide +kernel

private theorem check_788 : checkedPrimes 788 2 = true := by
  decide +kernel

private theorem check_790 : checkedPrimes 790 2 = true := by
  decide +kernel

private theorem check_792 : checkedPrimes 792 2 = true := by
  decide +kernel

private theorem check_794 : checkedPrimes 794 2 = true := by
  decide +kernel

private theorem check_796 : checkedPrimes 796 2 = true := by
  decide +kernel

private theorem check_798 : checkedPrimes 798 2 = true := by
  decide +kernel

private theorem check_800 : checkedPrimes 800 1 = true := by
  decide +kernel

theorem range_752 : CertifiedRange 752 801 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_752)
    (certifiedRange_join
    (certifiedRange_of_check check_754)
    (certifiedRange_of_check check_756)))
    (certifiedRange_join
    (certifiedRange_of_check check_758)
    (certifiedRange_join
    check_760
    (certifiedRange_of_check check_762))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_764)
    (certifiedRange_join
    (certifiedRange_of_check check_766)
    (certifiedRange_of_check check_768)))
    (certifiedRange_join
    (certifiedRange_of_check check_770)
    (certifiedRange_join
    (certifiedRange_of_check check_772)
    (certifiedRange_of_check check_774)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_776)
    (certifiedRange_join
    (certifiedRange_of_check check_778)
    (certifiedRange_of_check check_780)))
    (certifiedRange_join
    (certifiedRange_of_check check_782)
    (certifiedRange_join
    (certifiedRange_of_check check_784)
    (certifiedRange_of_check check_786))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_788)
    (certifiedRange_join
    (certifiedRange_of_check check_790)
    (certifiedRange_of_check check_792)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_794)
    (certifiedRange_of_check check_796))
    (certifiedRange_join
    (certifiedRange_of_check check_798)
    (certifiedRange_of_check check_800))))))

end DivisorDecimalScreen.FourPrimeInterval
