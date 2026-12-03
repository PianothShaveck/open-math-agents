import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_351 : checkedPrimes 351 2 = true := by
  decide +kernel

private theorem check_353 : checkedPrimes 353 2 = true := by
  decide +kernel

private theorem check_355 : checkedPrimes 355 2 = true := by
  decide +kernel

private theorem check_357 : checkedPrimes 357 2 = true := by
  decide +kernel

private theorem check_359 : checkedPrimes 359 2 = true := by
  decide +kernel

private theorem check_361 : checkedPrimes 361 2 = true := by
  decide +kernel

private theorem check_363 : checkedPrimes 363 2 = true := by
  decide +kernel

private theorem check_365 : checkedPrimes 365 2 = true := by
  decide +kernel

private theorem check_367 : checkedPrimes 367 2 = true := by
  decide +kernel

private theorem check_369 : checkedPrimes 369 2 = true := by
  decide +kernel

private theorem check_371 : checkedPrimes 371 2 = true := by
  decide +kernel

private theorem check_373 : checkedPrimes 373 2 = true := by
  decide +kernel

private theorem check_375 : checkedPrimes 375 2 = true := by
  decide +kernel

private theorem check_377 : checkedPrimes 377 2 = true := by
  decide +kernel

private theorem check_379 : checkedPrimes 379 2 = true := by
  decide +kernel

private theorem check_381 : checkedPrimes 381 2 = true := by
  decide +kernel

private theorem check_383 : checkedPrimes 383 2 = true := by
  decide +kernel

private theorem check_385 : checkedPrimes 385 2 = true := by
  decide +kernel

private theorem check_387 : checkedPrimes 387 2 = true := by
  decide +kernel

private theorem check_389 : checkedPrimes 389 2 = true := by
  decide +kernel

private theorem check_391 : checkedPrimes 391 2 = true := by
  decide +kernel

private theorem check_393 : checkedPrimes 393 2 = true := by
  decide +kernel

private theorem check_395 : checkedPrimes 395 2 = true := by
  decide +kernel

private theorem check_397 : checkedPrimes 397 2 = true := by
  decide +kernel

private theorem check_399 : checkedPrimes 399 2 = true := by
  decide +kernel

theorem range_351 : CertifiedRange 351 401 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_351)
    (certifiedRange_join
    (certifiedRange_of_check check_353)
    (certifiedRange_of_check check_355)))
    (certifiedRange_join
    (certifiedRange_of_check check_357)
    (certifiedRange_join
    (certifiedRange_of_check check_359)
    (certifiedRange_of_check check_361))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_363)
    (certifiedRange_join
    (certifiedRange_of_check check_365)
    (certifiedRange_of_check check_367)))
    (certifiedRange_join
    (certifiedRange_of_check check_369)
    (certifiedRange_join
    (certifiedRange_of_check check_371)
    (certifiedRange_of_check check_373)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_375)
    (certifiedRange_join
    (certifiedRange_of_check check_377)
    (certifiedRange_of_check check_379)))
    (certifiedRange_join
    (certifiedRange_of_check check_381)
    (certifiedRange_join
    (certifiedRange_of_check check_383)
    (certifiedRange_of_check check_385))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_387)
    (certifiedRange_join
    (certifiedRange_of_check check_389)
    (certifiedRange_of_check check_391)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_393)
    (certifiedRange_of_check check_395))
    (certifiedRange_join
    (certifiedRange_of_check check_397)
    (certifiedRange_of_check check_399))))))

end DivisorDecimalScreen.FourPrimeInterval
