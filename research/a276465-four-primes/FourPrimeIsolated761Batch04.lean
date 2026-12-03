import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_761_8 : Obligation :=
  .clustered 9 4 ⟨⟨761,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,1⟩⟩

theorem task_761_8_sound : task_761_8.Sound :=
  Obligation.sound (by decide +kernel)

def task_761_9 : Obligation :=
  .clustered 10 3 ⟨⟨761,0,3,3,1,0,0⟩, ⟨900,1000⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

theorem task_761_9_sound : task_761_9.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
