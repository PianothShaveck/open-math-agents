import FourPrimeSmallRange
import FourPrimeSmall053
import FourPrimeSmall059
import FourPrimeSmall061
import FourPrimeSmall067
import FourPrimeSmall071
import FourPrimeSmall073
import FourPrimeSmall079
import FourPrimeSmall083
import FourPrimeSmall089
import FourPrimeSmall097

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem range_51 : CertifiedRange 51 101 := by
  apply certifiedRange_of_prime_list (ps := [53, 59, 61, 67, 71, 73, 79, 83, 89, 97]) (by decide +kernel)
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact small_53
  · exact small_59
  · exact small_61
  · exact small_67
  · exact small_71
  · exact small_73
  · exact small_79
  · exact small_83
  · exact small_89
  · exact small_97

end DivisorDecimalScreen.FourPrimeInterval
