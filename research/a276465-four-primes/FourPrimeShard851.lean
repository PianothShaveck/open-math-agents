import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated881

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_851 : checkedPrimes 851 2 = true := by
  decide +kernel

private theorem check_853 : checkedPrimes 853 2 = true := by
  decide +kernel

private theorem check_855 : checkedPrimes 855 2 = true := by
  decide +kernel

private theorem check_857 : checkedPrimes 857 2 = true := by
  decide +kernel

private theorem check_859 : checkedPrimes 859 2 = true := by
  decide +kernel

private theorem check_861 : checkedPrimes 861 2 = true := by
  decide +kernel

private theorem check_863 : checkedPrimes 863 2 = true := by
  decide +kernel

private theorem check_865 : checkedPrimes 865 2 = true := by
  decide +kernel

private theorem check_867 : checkedPrimes 867 2 = true := by
  decide +kernel

private theorem check_869 : checkedPrimes 869 2 = true := by
  decide +kernel

private theorem check_871 : checkedPrimes 871 2 = true := by
  decide +kernel

private theorem check_873 : checkedPrimes 873 2 = true := by
  decide +kernel

private theorem check_875 : checkedPrimes 875 2 = true := by
  decide +kernel

private theorem check_877 : checkedPrimes 877 2 = true := by
  decide +kernel

private theorem check_879 : checkedPrimes 879 2 = true := by
  decide +kernel

private theorem check_881 : CertifiedRange 881 883 := by
  apply certifiedRange_of_prime_list (ps := [881]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_881

private theorem check_883 : checkedPrimes 883 2 = true := by
  decide +kernel

private theorem check_885 : checkedPrimes 885 2 = true := by
  decide +kernel

private theorem check_887 : checkedPrimes 887 2 = true := by
  decide +kernel

private theorem check_889 : checkedPrimes 889 2 = true := by
  decide +kernel

private theorem check_891 : checkedPrimes 891 2 = true := by
  decide +kernel

private theorem check_893 : checkedPrimes 893 2 = true := by
  decide +kernel

private theorem check_895 : checkedPrimes 895 2 = true := by
  decide +kernel

private theorem check_897 : checkedPrimes 897 2 = true := by
  decide +kernel

private theorem check_899 : checkedPrimes 899 2 = true := by
  decide +kernel

theorem range_851 : CertifiedRange 851 901 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_851)
    (certifiedRange_join
    (certifiedRange_of_check check_853)
    (certifiedRange_of_check check_855)))
    (certifiedRange_join
    (certifiedRange_of_check check_857)
    (certifiedRange_join
    (certifiedRange_of_check check_859)
    (certifiedRange_of_check check_861))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_863)
    (certifiedRange_join
    (certifiedRange_of_check check_865)
    (certifiedRange_of_check check_867)))
    (certifiedRange_join
    (certifiedRange_of_check check_869)
    (certifiedRange_join
    (certifiedRange_of_check check_871)
    (certifiedRange_of_check check_873)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_875)
    (certifiedRange_join
    (certifiedRange_of_check check_877)
    (certifiedRange_of_check check_879)))
    (certifiedRange_join
    check_881
    (certifiedRange_join
    (certifiedRange_of_check check_883)
    (certifiedRange_of_check check_885))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_887)
    (certifiedRange_join
    (certifiedRange_of_check check_889)
    (certifiedRange_of_check check_891)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_893)
    (certifiedRange_of_check check_895))
    (certifiedRange_join
    (certifiedRange_of_check check_897)
    (certifiedRange_of_check check_899))))))

end DivisorDecimalScreen.FourPrimeInterval
