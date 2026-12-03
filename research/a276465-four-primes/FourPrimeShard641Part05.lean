import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_5 : Obligation :=
  .clustered 6 7 ⟨⟨641,0,3,4,1,0,0⟩, ⟨9000000,9261000⟩, ⟨7,9⟩, ⟨1000001,1323000⟩, ⟨10,9⟩⟩

theorem task_641_5_sound : task_641_5.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
