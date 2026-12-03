import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated911
import FourPrimeIsolated941

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_901 : checkedPrimes 901 2 = true := by
  decide +kernel

private theorem check_903 : checkedPrimes 903 2 = true := by
  decide +kernel

private theorem check_905 : checkedPrimes 905 2 = true := by
  decide +kernel

private theorem check_907 : checkedPrimes 907 2 = true := by
  decide +kernel

private theorem check_909 : checkedPrimes 909 2 = true := by
  decide +kernel

private theorem check_911 : CertifiedRange 911 913 := by
  apply certifiedRange_of_prime_list (ps := [911]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_911

private theorem check_913 : checkedPrimes 913 2 = true := by
  decide +kernel

private theorem check_915 : checkedPrimes 915 2 = true := by
  decide +kernel

private theorem check_917 : checkedPrimes 917 2 = true := by
  decide +kernel

private theorem check_919 : checkedPrimes 919 2 = true := by
  decide +kernel

private theorem check_921 : checkedPrimes 921 2 = true := by
  decide +kernel

private theorem check_923 : checkedPrimes 923 2 = true := by
  decide +kernel

private theorem check_925 : checkedPrimes 925 2 = true := by
  decide +kernel

private theorem check_927 : checkedPrimes 927 2 = true := by
  decide +kernel

private theorem check_929 : checkedPrimes 929 2 = true := by
  decide +kernel

private theorem check_931 : checkedPrimes 931 2 = true := by
  decide +kernel

private theorem check_933 : checkedPrimes 933 2 = true := by
  decide +kernel

private theorem check_935 : checkedPrimes 935 2 = true := by
  decide +kernel

private theorem check_937 : checkedPrimes 937 2 = true := by
  decide +kernel

private theorem check_939 : checkedPrimes 939 2 = true := by
  decide +kernel

private theorem check_941 : CertifiedRange 941 943 := by
  apply certifiedRange_of_prime_list (ps := [941]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_941

private theorem check_943 : checkedPrimes 943 2 = true := by
  decide +kernel

private theorem check_945 : checkedPrimes 945 2 = true := by
  decide +kernel

private theorem check_947 : checkedPrimes 947 2 = true := by
  decide +kernel

private theorem check_949 : checkedPrimes 949 2 = true := by
  decide +kernel

theorem range_901 : CertifiedRange 901 951 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_901)
    (certifiedRange_join
    (certifiedRange_of_check check_903)
    (certifiedRange_of_check check_905)))
    (certifiedRange_join
    (certifiedRange_of_check check_907)
    (certifiedRange_join
    (certifiedRange_of_check check_909)
    check_911)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_913)
    (certifiedRange_join
    (certifiedRange_of_check check_915)
    (certifiedRange_of_check check_917)))
    (certifiedRange_join
    (certifiedRange_of_check check_919)
    (certifiedRange_join
    (certifiedRange_of_check check_921)
    (certifiedRange_of_check check_923)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_925)
    (certifiedRange_join
    (certifiedRange_of_check check_927)
    (certifiedRange_of_check check_929)))
    (certifiedRange_join
    (certifiedRange_of_check check_931)
    (certifiedRange_join
    (certifiedRange_of_check check_933)
    (certifiedRange_of_check check_935))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_937)
    (certifiedRange_join
    (certifiedRange_of_check check_939)
    check_941))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_943)
    (certifiedRange_of_check check_945))
    (certifiedRange_join
    (certifiedRange_of_check check_947)
    (certifiedRange_of_check check_949))))))

end DivisorDecimalScreen.FourPrimeInterval
