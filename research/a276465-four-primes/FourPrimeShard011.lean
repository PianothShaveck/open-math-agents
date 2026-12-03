import FourPrimeSmallRange
import FourPrimeSmall011
import FourPrimeSmall013
import FourPrimeSmall017
import FourPrimeSmall019
import FourPrimeSmall023
import FourPrimeSmall029
import FourPrimeSmall031
import FourPrimeSmall037
import FourPrimeSmall041
import FourPrimeSmall043
import FourPrimeSmall047

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem range_11 : CertifiedRange 11 51 := by
  apply certifiedRange_of_prime_list (ps := [11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47]) (by decide +kernel)
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact small_11
  · exact small_13
  · exact small_17
  · exact small_19
  · exact small_23
  · exact small_29
  · exact small_31
  · exact small_37
  · exact small_41
  · exact small_43
  · exact small_47

end DivisorDecimalScreen.FourPrimeInterval
