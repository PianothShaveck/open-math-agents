import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_7 : Obligation :=
  .clustered 7 6 ⟨⟨641,0,3,4,1,0,0⟩, ⟨900000,926100⟩, ⟨9,10⟩, ⟨100000,102900⟩, ⟨1,0⟩⟩

theorem task_641_7_sound : task_641_7.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
