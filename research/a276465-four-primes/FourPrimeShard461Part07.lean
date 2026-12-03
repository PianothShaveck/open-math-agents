import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_7 : Obligation :=
  .clustered 9 4 ⟨⟨461,0,3,3,1,0,0⟩, ⟨9681,10000⟩, ⟨3,7⟩, ⟨1384,3334⟩, ⟨5,1⟩⟩

theorem task_461_7_sound : task_461_7.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
