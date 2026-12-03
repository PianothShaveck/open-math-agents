import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_14 : Obligation :=
  .clustered 9 4 ⟨⟨641,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨9,10⟩, ⟨1000,1029⟩, ⟨1,0⟩⟩

theorem task_641_14_sound : task_641_14.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
