import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_13 : Obligation :=
  .clustered 9 4 ⟨⟨461,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨3,7⟩, ⟨1286,3087⟩, ⟨5,4⟩⟩

theorem task_461_13_sound : task_461_13.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
