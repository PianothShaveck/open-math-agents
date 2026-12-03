import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_951 : checkedPrimes 951 2 = true := by
  decide +kernel

private theorem check_953 : checkedPrimes 953 2 = true := by
  decide +kernel

private theorem check_955 : checkedPrimes 955 2 = true := by
  decide +kernel

private theorem check_957 : checkedPrimes 957 2 = true := by
  decide +kernel

private theorem check_959 : checkedPrimes 959 2 = true := by
  decide +kernel

private theorem check_961 : checkedPrimes 961 2 = true := by
  decide +kernel

private theorem check_963 : checkedPrimes 963 2 = true := by
  decide +kernel

private theorem check_965 : checkedPrimes 965 2 = true := by
  decide +kernel

private theorem check_967 : checkedPrimes 967 2 = true := by
  decide +kernel

private theorem check_969 : checkedPrimes 969 2 = true := by
  decide +kernel

private theorem check_971 : checkedPrimes 971 2 = true := by
  decide +kernel

private theorem check_973 : checkedPrimes 973 2 = true := by
  decide +kernel

private theorem check_975 : checkedPrimes 975 2 = true := by
  decide +kernel

private theorem check_977 : checkedPrimes 977 2 = true := by
  decide +kernel

private theorem check_979 : checkedPrimes 979 2 = true := by
  decide +kernel

private theorem check_981 : checkedPrimes 981 2 = true := by
  decide +kernel

private theorem check_983 : checkedPrimes 983 2 = true := by
  decide +kernel

private theorem check_985 : checkedPrimes 985 2 = true := by
  decide +kernel

private theorem check_987 : checkedPrimes 987 2 = true := by
  decide +kernel

private theorem check_989 : checkedPrimes 989 2 = true := by
  decide +kernel

private theorem check_991 : checkedPrimes 991 2 = true := by
  decide +kernel

private theorem check_993 : checkedPrimes 993 2 = true := by
  decide +kernel

private theorem check_995 : checkedPrimes 995 2 = true := by
  decide +kernel

private theorem check_997 : checkedPrimes 997 2 = true := by
  decide +kernel

private theorem check_999 : checkedPrimes 999 1 = true := by
  decide +kernel

theorem range_951 : CertifiedRange 951 1000 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_951)
    (certifiedRange_join
    (certifiedRange_of_check check_953)
    (certifiedRange_of_check check_955)))
    (certifiedRange_join
    (certifiedRange_of_check check_957)
    (certifiedRange_join
    (certifiedRange_of_check check_959)
    (certifiedRange_of_check check_961))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_963)
    (certifiedRange_join
    (certifiedRange_of_check check_965)
    (certifiedRange_of_check check_967)))
    (certifiedRange_join
    (certifiedRange_of_check check_969)
    (certifiedRange_join
    (certifiedRange_of_check check_971)
    (certifiedRange_of_check check_973)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_975)
    (certifiedRange_join
    (certifiedRange_of_check check_977)
    (certifiedRange_of_check check_979)))
    (certifiedRange_join
    (certifiedRange_of_check check_981)
    (certifiedRange_join
    (certifiedRange_of_check check_983)
    (certifiedRange_of_check check_985))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_987)
    (certifiedRange_join
    (certifiedRange_of_check check_989)
    (certifiedRange_of_check check_991)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_993)
    (certifiedRange_of_check check_995))
    (certifiedRange_join
    (certifiedRange_of_check check_997)
    (certifiedRange_of_check check_999))))))

end DivisorDecimalScreen.FourPrimeInterval
