import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_2 : Obligation :=
  .clustered 8 5 ⟨⟨461,0,3,3,1,0,0⟩, ⟨90000,92610⟩, ⟨7,9⟩, ⟨10001,13230⟩, ⟨10,7⟩⟩

theorem task_461_2_sound : task_461_2.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
