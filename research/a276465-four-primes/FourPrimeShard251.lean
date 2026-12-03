import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_251 : checkedPrimes 251 2 = true := by
  decide +kernel

private theorem check_253 : checkedPrimes 253 2 = true := by
  decide +kernel

private theorem check_255 : checkedPrimes 255 2 = true := by
  decide +kernel

private theorem check_257 : checkedPrimes 257 2 = true := by
  decide +kernel

private theorem check_259 : checkedPrimes 259 2 = true := by
  decide +kernel

private theorem check_261 : checkedPrimes 261 2 = true := by
  decide +kernel

private theorem check_263 : checkedPrimes 263 2 = true := by
  decide +kernel

private theorem check_265 : checkedPrimes 265 2 = true := by
  decide +kernel

private theorem check_267 : checkedPrimes 267 2 = true := by
  decide +kernel

private theorem check_269 : checkedPrimes 269 2 = true := by
  decide +kernel

private theorem check_271 : checkedPrimes 271 2 = true := by
  decide +kernel

private theorem check_273 : checkedPrimes 273 2 = true := by
  decide +kernel

private theorem check_275 : checkedPrimes 275 2 = true := by
  decide +kernel

private theorem check_277 : checkedPrimes 277 2 = true := by
  decide +kernel

private theorem check_279 : checkedPrimes 279 2 = true := by
  decide +kernel

private theorem check_281 : checkedPrimes 281 2 = true := by
  decide +kernel

private theorem check_283 : checkedPrimes 283 2 = true := by
  decide +kernel

private theorem check_285 : checkedPrimes 285 2 = true := by
  decide +kernel

private theorem check_287 : checkedPrimes 287 2 = true := by
  decide +kernel

private theorem check_289 : checkedPrimes 289 2 = true := by
  decide +kernel

private theorem check_291 : checkedPrimes 291 2 = true := by
  decide +kernel

private theorem check_293 : checkedPrimes 293 2 = true := by
  decide +kernel

private theorem check_295 : checkedPrimes 295 2 = true := by
  decide +kernel

private theorem check_297 : checkedPrimes 297 2 = true := by
  decide +kernel

private theorem check_299 : checkedPrimes 299 2 = true := by
  decide +kernel

theorem range_251 : CertifiedRange 251 301 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_251)
    (certifiedRange_join
    (certifiedRange_of_check check_253)
    (certifiedRange_of_check check_255)))
    (certifiedRange_join
    (certifiedRange_of_check check_257)
    (certifiedRange_join
    (certifiedRange_of_check check_259)
    (certifiedRange_of_check check_261))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_263)
    (certifiedRange_join
    (certifiedRange_of_check check_265)
    (certifiedRange_of_check check_267)))
    (certifiedRange_join
    (certifiedRange_of_check check_269)
    (certifiedRange_join
    (certifiedRange_of_check check_271)
    (certifiedRange_of_check check_273)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_275)
    (certifiedRange_join
    (certifiedRange_of_check check_277)
    (certifiedRange_of_check check_279)))
    (certifiedRange_join
    (certifiedRange_of_check check_281)
    (certifiedRange_join
    (certifiedRange_of_check check_283)
    (certifiedRange_of_check check_285))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_287)
    (certifiedRange_join
    (certifiedRange_of_check check_289)
    (certifiedRange_of_check check_291)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_293)
    (certifiedRange_of_check check_295))
    (certifiedRange_join
    (certifiedRange_of_check check_297)
    (certifiedRange_of_check check_299))))))

end DivisorDecimalScreen.FourPrimeInterval
