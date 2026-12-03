import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_571_8 : Obligation :=
  .clustered 9 4 ⟨⟨571,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨3,7⟩, ⟨1324,3334⟩, ⟨5,4⟩⟩

theorem task_571_8_sound : task_571_8.Sound :=
  Obligation.sound (by decide +kernel)

def task_571_9 : Obligation :=
  .clustered 10 3 ⟨⟨571,0,3,3,1,0,0⟩, ⟨900,1000⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

theorem task_571_9_sound : task_571_9.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
