import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_641_12 : Obligation :=
  .clustered 8 5 ⟨⟨641,0,3,5,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,3⟩⟩

theorem task_641_12_sound : task_641_12.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
