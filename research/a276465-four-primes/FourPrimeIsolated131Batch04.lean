import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_131_10 : Obligation :=
  .clustered 10 3 ⟨⟨131,0,3,3,1,0,0⟩, ⟨917,1000⟩, ⟨0,1⟩, ⟨918,1000⟩, ⟨1,0⟩⟩

theorem task_131_10_sound : task_131_10.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
