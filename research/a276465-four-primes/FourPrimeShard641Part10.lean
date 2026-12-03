import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_10 : Obligation :=
  .clustered 8 5 ⟨⟨641,0,3,4,1,0,0⟩, ⟨90000,92610⟩, ⟨0,1⟩, ⟨90001,100000⟩, ⟨1,0⟩⟩

theorem task_641_10_sound : task_641_10.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
