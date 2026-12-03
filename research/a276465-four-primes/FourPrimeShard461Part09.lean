import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_9 : Obligation :=
  .clustered 7 6 ⟨⟨461,0,3,4,2,0,0⟩, ⟨968100,1000000⟩, ⟨3,7⟩, ⟨138301,333334⟩, ⟨5,2⟩⟩

theorem task_461_9_sound : task_461_9.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
