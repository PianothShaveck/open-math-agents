import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_8 : Obligation :=
  .clustered 7 6 ⟨⟨641,0,3,4,2,0,0⟩, ⟨900000,926100⟩, ⟨1,3⟩, ⟨300001,926100⟩, ⟨10,9⟩⟩

theorem task_641_8_sound : task_641_8.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
