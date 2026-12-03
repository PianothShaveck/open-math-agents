import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_11 : Obligation :=
  .clustered 8 5 ⟨⟨641,0,3,4,1,0,0⟩, ⟨90000,92610⟩, ⟨9,10⟩, ⟨10000,10290⟩, ⟨1,0⟩⟩

theorem task_641_11_sound : task_641_11.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
