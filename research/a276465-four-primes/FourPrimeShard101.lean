import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated131

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_101 : checkedPrimes 101 2 = true := by
  decide +kernel

private theorem check_103 : checkedPrimes 103 2 = true := by
  decide +kernel

private theorem check_105 : checkedPrimes 105 2 = true := by
  decide +kernel

private theorem check_107 : checkedPrimes 107 2 = true := by
  decide +kernel

private theorem check_109 : checkedPrimes 109 2 = true := by
  decide +kernel

private theorem check_111 : checkedPrimes 111 2 = true := by
  decide +kernel

private theorem check_113 : checkedPrimes 113 2 = true := by
  decide +kernel

private theorem check_115 : checkedPrimes 115 2 = true := by
  decide +kernel

private theorem check_117 : checkedPrimes 117 2 = true := by
  decide +kernel

private theorem check_119 : checkedPrimes 119 2 = true := by
  decide +kernel

private theorem check_121 : checkedPrimes 121 2 = true := by
  decide +kernel

private theorem check_123 : checkedPrimes 123 2 = true := by
  decide +kernel

private theorem check_125 : checkedPrimes 125 2 = true := by
  decide +kernel

private theorem check_127 : checkedPrimes 127 2 = true := by
  decide +kernel

private theorem check_129 : checkedPrimes 129 2 = true := by
  decide +kernel

private theorem check_131 : CertifiedRange 131 133 := by
  apply certifiedRange_of_prime_list (ps := [131]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_131

private theorem check_133 : checkedPrimes 133 2 = true := by
  decide +kernel

private theorem check_135 : checkedPrimes 135 2 = true := by
  decide +kernel

private theorem check_137 : checkedPrimes 137 2 = true := by
  decide +kernel

private theorem check_139 : checkedPrimes 139 2 = true := by
  decide +kernel

private theorem check_141 : checkedPrimes 141 2 = true := by
  decide +kernel

private theorem check_143 : checkedPrimes 143 2 = true := by
  decide +kernel

private theorem check_145 : checkedPrimes 145 2 = true := by
  decide +kernel

private theorem check_147 : checkedPrimes 147 2 = true := by
  decide +kernel

private theorem check_149 : checkedPrimes 149 2 = true := by
  decide +kernel

theorem range_101 : CertifiedRange 101 151 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_101)
    (certifiedRange_join
    (certifiedRange_of_check check_103)
    (certifiedRange_of_check check_105)))
    (certifiedRange_join
    (certifiedRange_of_check check_107)
    (certifiedRange_join
    (certifiedRange_of_check check_109)
    (certifiedRange_of_check check_111))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_113)
    (certifiedRange_join
    (certifiedRange_of_check check_115)
    (certifiedRange_of_check check_117)))
    (certifiedRange_join
    (certifiedRange_of_check check_119)
    (certifiedRange_join
    (certifiedRange_of_check check_121)
    (certifiedRange_of_check check_123)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_125)
    (certifiedRange_join
    (certifiedRange_of_check check_127)
    (certifiedRange_of_check check_129)))
    (certifiedRange_join
    check_131
    (certifiedRange_join
    (certifiedRange_of_check check_133)
    (certifiedRange_of_check check_135))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_137)
    (certifiedRange_join
    (certifiedRange_of_check check_139)
    (certifiedRange_of_check check_141)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_143)
    (certifiedRange_of_check check_145))
    (certifiedRange_join
    (certifiedRange_of_check check_147)
    (certifiedRange_of_check check_149))))))

end DivisorDecimalScreen.FourPrimeInterval
