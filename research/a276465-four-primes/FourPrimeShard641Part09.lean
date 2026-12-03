import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_9 : Obligation :=
  .clustered 7 6 ⟨⟨641,0,3,4,2,0,0⟩, ⟨900000,926100⟩, ⟨7,9⟩, ⟨100001,132300⟩, ⟨10,9⟩⟩

theorem task_641_9_sound : task_641_9.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
