import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_3 : Obligation :=
  .clustered 9 4 ⟨⟨641,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,3⟩⟩

theorem task_641_3_sound : task_641_3.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
