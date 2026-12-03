import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_6 : Obligation :=
  .clustered 7 6 ⟨⟨641,0,3,4,1,0,0⟩, ⟨900000,926100⟩, ⟨0,1⟩, ⟨900001,1000000⟩, ⟨1,0⟩⟩

theorem task_641_6_sound : task_641_6.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
