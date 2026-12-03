import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_0 : Obligation :=
  .clustered 10 3 ⟨⟨641,0,3,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨642,1000⟩, ⟨10,3⟩⟩

theorem task_641_0_sound : task_641_0.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
