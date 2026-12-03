import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_311_12 : Obligation :=
  .clustered 9 4 ⟨⟨311,0,3,4,1,0,0⟩, ⟨9261,9330⟩, ⟨3,7⟩, ⟨1324,3110⟩, ⟨5,4⟩⟩

theorem task_311_12_sound : task_311_12.Sound :=
  Obligation.sound (by decide +kernel)

def task_311_13 : Obligation :=
  .clustered 10 3 ⟨⟨311,0,3,3,1,0,0⟩, ⟨900,933⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

theorem task_311_13_sound : task_311_13.Sound :=
  Obligation.sound (by decide +kernel)

def task_311_14 : Obligation :=
  .clustered 10 3 ⟨⟨311,0,3,3,1,0,0⟩, ⟨933,1000⟩, ⟨1,3⟩, ⟨312,1000⟩, ⟨10,7⟩⟩

theorem task_311_14_sound : task_311_14.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
