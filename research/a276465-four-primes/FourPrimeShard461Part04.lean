import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_4 : Obligation :=
  .clustered 9 4 ⟨⟨461,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨9,10⟩, ⟨1000,1029⟩, ⟨1,0⟩⟩

theorem task_461_4_sound : task_461_4.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
