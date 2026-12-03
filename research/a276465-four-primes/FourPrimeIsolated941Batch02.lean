import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_941_4 : Obligation :=
  .clustered 9 4 ⟨⟨941,0,3,4,1,0,0⟩, ⟨9410,10000⟩, ⟨7,9⟩, ⟨1046,1429⟩, ⟨10,9⟩⟩

theorem task_941_4_sound : task_941_4.Sound :=
  Obligation.sound (by decide +kernel)

def task_941_5 : Obligation :=
  .clustered 10 3 ⟨⟨941,0,3,3,1,0,0⟩, ⟨941,1000⟩, ⟨0,1⟩, ⟨942,1000⟩, ⟨1,0⟩⟩

theorem task_941_5_sound : task_941_5.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
