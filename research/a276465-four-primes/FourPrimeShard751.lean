import FourPrimeStart
import FourPrimeSmallRange
import FourPrimeIsolated751

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

private theorem check_751 : CertifiedRange 751 752 := by
  apply certifiedRange_of_prime_list (ps := [751]) (by decide +kernel)
  intro p hp
  simp only [List.mem_singleton] at hp
  subst p
  exact isolated_751

theorem range_751 : CertifiedRange 751 752 :=
  check_751

end DivisorDecimalScreen.FourPrimeInterval
