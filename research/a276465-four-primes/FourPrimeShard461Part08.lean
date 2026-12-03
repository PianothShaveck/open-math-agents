import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_8 : Obligation :=
  .clustered 7 6 ⟨⟨461,0,3,4,1,0,0⟩, ⟨968100,1000000⟩, ⟨3,7⟩, ⟨138301,333334⟩, ⟨5,4⟩⟩

theorem task_461_8_sound : task_461_8.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
