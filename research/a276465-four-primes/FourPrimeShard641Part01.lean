import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_1 : Obligation :=
  .clustered 9 4 ⟨⟨641,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨3,7⟩, ⟨1286,3087⟩, ⟨5,1⟩⟩

theorem task_641_1_sound : task_641_1.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
