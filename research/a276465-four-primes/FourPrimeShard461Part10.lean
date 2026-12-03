import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_10 : Obligation :=
  .clustered 8 5 ⟨⟨461,0,3,4,1,0,0⟩, ⟨96810,100000⟩, ⟨0,1⟩, ⟨96811,100000⟩, ⟨1,0⟩⟩

theorem task_461_10_sound : task_461_10.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
