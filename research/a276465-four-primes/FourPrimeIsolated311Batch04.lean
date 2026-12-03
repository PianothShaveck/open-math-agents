import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_311_8 : Obligation :=
  .clustered 9 4 ⟨⟨311,0,3,3,1,0,0⟩, ⟨9261,9330⟩, ⟨0,1⟩, ⟨9262,10000⟩, ⟨1,0⟩⟩

theorem task_311_8_sound : task_311_8.Sound :=
  Obligation.sound (by decide +kernel)

def task_311_9 : Obligation :=
  .clustered 9 4 ⟨⟨311,0,3,3,1,0,0⟩, ⟨9261,9330⟩, ⟨9,10⟩, ⟨1000,1037⟩, ⟨1,0⟩⟩

theorem task_311_9_sound : task_311_9.Sound :=
  Obligation.sound (by decide +kernel)

def task_311_10 : Obligation :=
  .clustered 9 4 ⟨⟨311,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,7⟩⟩

theorem task_311_10_sound : task_311_10.Sound :=
  Obligation.sound (by decide +kernel)

def task_311_11 : Obligation :=
  .clustered 9 4 ⟨⟨311,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨7,9⟩, ⟨1001,1323⟩, ⟨10,7⟩⟩

theorem task_311_11_sound : task_311_11.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
