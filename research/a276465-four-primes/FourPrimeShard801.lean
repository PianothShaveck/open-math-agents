import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated821

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_801 : checkedPrimes 801 2 = true := by
  decide +kernel

private theorem check_803 : checkedPrimes 803 2 = true := by
  decide +kernel

private theorem check_805 : checkedPrimes 805 2 = true := by
  decide +kernel

private theorem check_807 : checkedPrimes 807 2 = true := by
  decide +kernel

private theorem check_809 : checkedPrimes 809 2 = true := by
  decide +kernel

private theorem check_811 : checkedPrimes 811 2 = true := by
  decide +kernel

private theorem check_813 : checkedPrimes 813 2 = true := by
  decide +kernel

private theorem check_815 : checkedPrimes 815 2 = true := by
  decide +kernel

private theorem check_817 : checkedPrimes 817 2 = true := by
  decide +kernel

private theorem check_819 : checkedPrimes 819 2 = true := by
  decide +kernel

private theorem check_821 : CertifiedRange 821 823 := by
  apply certifiedRange_of_prime_list (ps := [821]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_821

private theorem check_823 : checkedPrimes 823 2 = true := by
  decide +kernel

private theorem check_825 : checkedPrimes 825 2 = true := by
  decide +kernel

private theorem check_827 : checkedPrimes 827 2 = true := by
  decide +kernel

private theorem check_829 : checkedPrimes 829 2 = true := by
  decide +kernel

private theorem check_831 : checkedPrimes 831 2 = true := by
  decide +kernel

private theorem check_833 : checkedPrimes 833 2 = true := by
  decide +kernel

private theorem check_835 : checkedPrimes 835 2 = true := by
  decide +kernel

private theorem check_837 : checkedPrimes 837 2 = true := by
  decide +kernel

private theorem check_839 : checkedPrimes 839 2 = true := by
  decide +kernel

private theorem check_841 : checkedPrimes 841 2 = true := by
  decide +kernel

private theorem check_843 : checkedPrimes 843 2 = true := by
  decide +kernel

private theorem check_845 : checkedPrimes 845 2 = true := by
  decide +kernel

private theorem check_847 : checkedPrimes 847 2 = true := by
  decide +kernel

private theorem check_849 : checkedPrimes 849 2 = true := by
  decide +kernel

theorem range_801 : CertifiedRange 801 851 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_801)
    (certifiedRange_join
    (certifiedRange_of_check check_803)
    (certifiedRange_of_check check_805)))
    (certifiedRange_join
    (certifiedRange_of_check check_807)
    (certifiedRange_join
    (certifiedRange_of_check check_809)
    (certifiedRange_of_check check_811))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_813)
    (certifiedRange_join
    (certifiedRange_of_check check_815)
    (certifiedRange_of_check check_817)))
    (certifiedRange_join
    (certifiedRange_of_check check_819)
    (certifiedRange_join
    check_821
    (certifiedRange_of_check check_823)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_825)
    (certifiedRange_join
    (certifiedRange_of_check check_827)
    (certifiedRange_of_check check_829)))
    (certifiedRange_join
    (certifiedRange_of_check check_831)
    (certifiedRange_join
    (certifiedRange_of_check check_833)
    (certifiedRange_of_check check_835))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_837)
    (certifiedRange_join
    (certifiedRange_of_check check_839)
    (certifiedRange_of_check check_841)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_843)
    (certifiedRange_of_check check_845))
    (certifiedRange_join
    (certifiedRange_of_check check_847)
    (certifiedRange_of_check check_849))))))

end DivisorDecimalScreen.FourPrimeInterval
