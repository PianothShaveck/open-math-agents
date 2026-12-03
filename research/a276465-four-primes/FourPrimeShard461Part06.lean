import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_6 : Obligation :=
  .clustered 9 4 ⟨⟨461,0,3,3,1,0,0⟩, ⟨9261,9681⟩, ⟨7,9⟩, ⟨1030,1383⟩, ⟨10,9⟩⟩

theorem task_461_6_sound : task_461_6.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
