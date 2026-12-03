import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_201 : checkedPrimes 201 2 = true := by
  decide +kernel

private theorem check_203 : checkedPrimes 203 2 = true := by
  decide +kernel

private theorem check_205 : checkedPrimes 205 2 = true := by
  decide +kernel

private theorem check_207 : checkedPrimes 207 2 = true := by
  decide +kernel

private theorem check_209 : checkedPrimes 209 2 = true := by
  decide +kernel

private theorem check_211 : checkedPrimes 211 2 = true := by
  decide +kernel

private theorem check_213 : checkedPrimes 213 2 = true := by
  decide +kernel

private theorem check_215 : checkedPrimes 215 2 = true := by
  decide +kernel

private theorem check_217 : checkedPrimes 217 2 = true := by
  decide +kernel

private theorem check_219 : checkedPrimes 219 2 = true := by
  decide +kernel

private theorem check_221 : checkedPrimes 221 2 = true := by
  decide +kernel

private theorem check_223 : checkedPrimes 223 2 = true := by
  decide +kernel

private theorem check_225 : checkedPrimes 225 2 = true := by
  decide +kernel

private theorem check_227 : checkedPrimes 227 2 = true := by
  decide +kernel

private theorem check_229 : checkedPrimes 229 2 = true := by
  decide +kernel

private theorem check_231 : checkedPrimes 231 2 = true := by
  decide +kernel

private theorem check_233 : checkedPrimes 233 2 = true := by
  decide +kernel

private theorem check_235 : checkedPrimes 235 2 = true := by
  decide +kernel

private theorem check_237 : checkedPrimes 237 2 = true := by
  decide +kernel

private theorem check_239 : checkedPrimes 239 2 = true := by
  decide +kernel

private theorem check_241 : checkedPrimes 241 2 = true := by
  decide +kernel

private theorem check_243 : checkedPrimes 243 2 = true := by
  decide +kernel

private theorem check_245 : checkedPrimes 245 2 = true := by
  decide +kernel

private theorem check_247 : checkedPrimes 247 2 = true := by
  decide +kernel

private theorem check_249 : checkedPrimes 249 2 = true := by
  decide +kernel

theorem range_201 : CertifiedRange 201 251 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_201)
    (certifiedRange_join
    (certifiedRange_of_check check_203)
    (certifiedRange_of_check check_205)))
    (certifiedRange_join
    (certifiedRange_of_check check_207)
    (certifiedRange_join
    (certifiedRange_of_check check_209)
    (certifiedRange_of_check check_211))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_213)
    (certifiedRange_join
    (certifiedRange_of_check check_215)
    (certifiedRange_of_check check_217)))
    (certifiedRange_join
    (certifiedRange_of_check check_219)
    (certifiedRange_join
    (certifiedRange_of_check check_221)
    (certifiedRange_of_check check_223)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_225)
    (certifiedRange_join
    (certifiedRange_of_check check_227)
    (certifiedRange_of_check check_229)))
    (certifiedRange_join
    (certifiedRange_of_check check_231)
    (certifiedRange_join
    (certifiedRange_of_check check_233)
    (certifiedRange_of_check check_235))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_237)
    (certifiedRange_join
    (certifiedRange_of_check check_239)
    (certifiedRange_of_check check_241)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_243)
    (certifiedRange_of_check check_245))
    (certifiedRange_join
    (certifiedRange_of_check check_247)
    (certifiedRange_of_check check_249))))))

end DivisorDecimalScreen.FourPrimeInterval
