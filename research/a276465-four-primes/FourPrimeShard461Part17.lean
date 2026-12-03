import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_461_17 : Obligation :=
  .clustered 9 4 ⟨⟨461,0,3,4,1,0,0⟩, ⟨9681,10000⟩, ⟨9,10⟩, ⟨1000,1112⟩, ⟨1,0⟩⟩

theorem task_461_17_sound : task_461_17.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
