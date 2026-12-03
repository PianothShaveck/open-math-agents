import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated311

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_301 : checkedPrimes 301 2 = true := by
  decide +kernel

private theorem check_303 : checkedPrimes 303 2 = true := by
  decide +kernel

private theorem check_305 : checkedPrimes 305 2 = true := by
  decide +kernel

private theorem check_307 : checkedPrimes 307 2 = true := by
  decide +kernel

private theorem check_309 : checkedPrimes 309 2 = true := by
  decide +kernel

private theorem check_311 : CertifiedRange 311 313 := by
  apply certifiedRange_of_prime_list (ps := [311]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_311

private theorem check_313 : checkedPrimes 313 2 = true := by
  decide +kernel

private theorem check_315 : checkedPrimes 315 2 = true := by
  decide +kernel

private theorem check_317 : checkedPrimes 317 2 = true := by
  decide +kernel

private theorem check_319 : checkedPrimes 319 2 = true := by
  decide +kernel

private theorem check_321 : checkedPrimes 321 2 = true := by
  decide +kernel

private theorem check_323 : checkedPrimes 323 2 = true := by
  decide +kernel

private theorem check_325 : checkedPrimes 325 2 = true := by
  decide +kernel

private theorem check_327 : checkedPrimes 327 2 = true := by
  decide +kernel

private theorem check_329 : checkedPrimes 329 2 = true := by
  decide +kernel

private theorem check_331 : checkedPrimes 331 2 = true := by
  decide +kernel

private theorem check_333 : checkedPrimes 333 2 = true := by
  decide +kernel

private theorem check_335 : checkedPrimes 335 2 = true := by
  decide +kernel

private theorem check_337 : checkedPrimes 337 2 = true := by
  decide +kernel

private theorem check_339 : checkedPrimes 339 2 = true := by
  decide +kernel

private theorem check_341 : checkedPrimes 341 2 = true := by
  decide +kernel

private theorem check_343 : checkedPrimes 343 2 = true := by
  decide +kernel

private theorem check_345 : checkedPrimes 345 2 = true := by
  decide +kernel

private theorem check_347 : checkedPrimes 347 2 = true := by
  decide +kernel

private theorem check_349 : checkedPrimes 349 2 = true := by
  decide +kernel

theorem range_301 : CertifiedRange 301 351 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_301)
    (certifiedRange_join
    (certifiedRange_of_check check_303)
    (certifiedRange_of_check check_305)))
    (certifiedRange_join
    (certifiedRange_of_check check_307)
    (certifiedRange_join
    (certifiedRange_of_check check_309)
    check_311)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_313)
    (certifiedRange_join
    (certifiedRange_of_check check_315)
    (certifiedRange_of_check check_317)))
    (certifiedRange_join
    (certifiedRange_of_check check_319)
    (certifiedRange_join
    (certifiedRange_of_check check_321)
    (certifiedRange_of_check check_323)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_325)
    (certifiedRange_join
    (certifiedRange_of_check check_327)
    (certifiedRange_of_check check_329)))
    (certifiedRange_join
    (certifiedRange_of_check check_331)
    (certifiedRange_join
    (certifiedRange_of_check check_333)
    (certifiedRange_of_check check_335))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_337)
    (certifiedRange_join
    (certifiedRange_of_check check_339)
    (certifiedRange_of_check check_341)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_343)
    (certifiedRange_of_check check_345))
    (certifiedRange_join
    (certifiedRange_of_check check_347)
    (certifiedRange_of_check check_349))))))

end DivisorDecimalScreen.FourPrimeInterval
