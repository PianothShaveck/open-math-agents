import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_5 : Obligation :=
  .clustered 9 4 ⟨⟨461,0,3,3,1,0,0⟩, ⟨9261,9681⟩, ⟨1,3⟩, ⟨3088,9681⟩, ⟨10,9⟩⟩

theorem task_461_5_sound : task_461_5.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
