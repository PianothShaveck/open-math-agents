import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated421
import FourPrimeIsolated431

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_401 : checkedPrimes 401 2 = true := by
  decide +kernel

private theorem check_403 : checkedPrimes 403 2 = true := by
  decide +kernel

private theorem check_405 : checkedPrimes 405 2 = true := by
  decide +kernel

private theorem check_407 : checkedPrimes 407 2 = true := by
  decide +kernel

private theorem check_409 : checkedPrimes 409 2 = true := by
  decide +kernel

private theorem check_411 : checkedPrimes 411 2 = true := by
  decide +kernel

private theorem check_413 : checkedPrimes 413 2 = true := by
  decide +kernel

private theorem check_415 : checkedPrimes 415 2 = true := by
  decide +kernel

private theorem check_417 : checkedPrimes 417 2 = true := by
  decide +kernel

private theorem check_419 : checkedPrimes 419 2 = true := by
  decide +kernel

private theorem check_421 : CertifiedRange 421 423 := by
  apply certifiedRange_of_prime_list (ps := [421]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_421

private theorem check_423 : checkedPrimes 423 2 = true := by
  decide +kernel

private theorem check_425 : checkedPrimes 425 2 = true := by
  decide +kernel

private theorem check_427 : checkedPrimes 427 2 = true := by
  decide +kernel

private theorem check_429 : checkedPrimes 429 2 = true := by
  decide +kernel

private theorem check_431 : CertifiedRange 431 433 := by
  apply certifiedRange_of_prime_list (ps := [431]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_431

private theorem check_433 : checkedPrimes 433 2 = true := by
  decide +kernel

private theorem check_435 : checkedPrimes 435 2 = true := by
  decide +kernel

private theorem check_437 : checkedPrimes 437 2 = true := by
  decide +kernel

private theorem check_439 : checkedPrimes 439 2 = true := by
  decide +kernel

private theorem check_441 : checkedPrimes 441 2 = true := by
  decide +kernel

private theorem check_443 : checkedPrimes 443 2 = true := by
  decide +kernel

private theorem check_445 : checkedPrimes 445 2 = true := by
  decide +kernel

private theorem check_447 : checkedPrimes 447 2 = true := by
  decide +kernel

private theorem check_449 : checkedPrimes 449 2 = true := by
  decide +kernel

theorem range_401 : CertifiedRange 401 451 :=
  (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_401)
    (certifiedRange_join
    (certifiedRange_of_check check_403)
    (certifiedRange_of_check check_405)))
    (certifiedRange_join
    (certifiedRange_of_check check_407)
    (certifiedRange_join
    (certifiedRange_of_check check_409)
    (certifiedRange_of_check check_411))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_413)
    (certifiedRange_join
    (certifiedRange_of_check check_415)
    (certifiedRange_of_check check_417)))
    (certifiedRange_join
    (certifiedRange_of_check check_419)
    (certifiedRange_join
    check_421
    (certifiedRange_of_check check_423)))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_425)
    (certifiedRange_join
    (certifiedRange_of_check check_427)
    (certifiedRange_of_check check_429)))
    (certifiedRange_join
    check_431
    (certifiedRange_join
    (certifiedRange_of_check check_433)
    (certifiedRange_of_check check_435))))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_437)
    (certifiedRange_join
    (certifiedRange_of_check check_439)
    (certifiedRange_of_check check_441)))
    (certifiedRange_join
    (certifiedRange_join
    (certifiedRange_of_check check_443)
    (certifiedRange_of_check check_445))
    (certifiedRange_join
    (certifiedRange_of_check check_447)
    (certifiedRange_of_check check_449))))))

end DivisorDecimalScreen.FourPrimeInterval
