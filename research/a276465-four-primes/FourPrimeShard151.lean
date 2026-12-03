import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_151 : checkedPrimes 151 2 = true := by
  decide +kernel

private theorem check_153 : checkedPrimes 153 2 = true := by
  decide +kernel

private theorem check_155 : checkedPrimes 155 2 = true := by
  decide +kernel

private theorem check_157 : checkedPrimes 157 2 = true := by
  decide +kernel

private theorem check_159 : checkedPrimes 159 2 = true := by
  decide +kernel

private theorem check_161 : checkedPrimes 161 2 = true := by
  decide +kernel

private theorem check_163 : checkedPrimes 163 2 = true := by
  decide +kernel

private theorem check_165 : checkedPrimes 165 2 = true := by
  decide +kernel

private theorem check_167 : checkedPrimes 167 2 = true := by
  decide +kernel

private theorem check_169 : checkedPrimes 169 2 = true := by
  decide +kernel

private theorem check_171 : checkedPrimes 171 2 = true := by
  decide +kernel

private theorem check_173 : checkedPrimes 173 2 = true := by
  decide +kernel

private theorem check_175 : checkedPrimes 175 2 = true := by
  decide +kernel

private theorem check_177 : checkedPrimes 177 2 = true := by
  decide +kernel

private theorem check_179 : checkedPrimes 179 2 = true := by
  decide +kernel

private theorem check_181 : checkedPrimes 181 2 = true := by
  decide +kernel

private theorem check_183 : checkedPrimes 183 2 = true := by
  decide +kernel

private theorem check_185 : checkedPrimes 185 2 = true := by
  decide +kernel

private theorem check_187 : checkedPrimes 187 2 = true := by
  decide +kernel

private theorem check_189 : checkedPrimes 189 2 = true := by
  decide +kernel

private theorem check_191 : checkedPrimes 191 2 = true := by
  decide +kernel

private theorem check_193 : checkedPrimes 193 2 = true := by
  decide +kernel

private theorem check_195 : checkedPrimes 195 2 = true := by
  decide +kernel

private theorem check_197 : checkedPrimes 197 2 = true := by
  decide +kernel

private theorem check_199 : checkedPrimes 199 2 = true := by
  decide +kernel

theorem range_151 : CertifiedRange 151 201 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_151)
    (certifiedRange_join
    (certifiedRange_of_check check_153)
    (certifiedRange_of_check check_155)))
    (certifiedRange_join
    (certifiedRange_of_check check_157)
    (certifiedRange_join
    (certifiedRange_of_check check_159)
    (certifiedRange_of_check check_161))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_163)
    (certifiedRange_join
    (certifiedRange_of_check check_165)
    (certifiedRange_of_check check_167)))
    (certifiedRange_join
    (certifiedRange_of_check check_169)
    (certifiedRange_join
    (certifiedRange_of_check check_171)
    (certifiedRange_of_check check_173)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_175)
    (certifiedRange_join
    (certifiedRange_of_check check_177)
    (certifiedRange_of_check check_179)))
    (certifiedRange_join
    (certifiedRange_of_check check_181)
    (certifiedRange_join
    (certifiedRange_of_check check_183)
    (certifiedRange_of_check check_185))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_187)
    (certifiedRange_join
    (certifiedRange_of_check check_189)
    (certifiedRange_of_check check_191)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_193)
    (certifiedRange_of_check check_195))
    (certifiedRange_join
    (certifiedRange_of_check check_197)
    (certifiedRange_of_check check_199))))))

end DivisorDecimalScreen.FourPrimeInterval
