import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_311_0 : Obligation :=
  .clustered 9 4 ⟨⟨311,0,3,2,1,0,0⟩, ⟨9330,10000⟩, ⟨1,3⟩, ⟨3111,10000⟩, ⟨10,1⟩⟩

theorem task_311_0_sound : task_311_0.Sound :=
  Obligation.sound (by decide +kernel)

def task_311_1 : Obligation :=
  .clustered 9 4 ⟨⟨311,0,3,2,1,0,0⟩, ⟨9330,10000⟩, ⟨7,9⟩, ⟨1037,1429⟩, ⟨10,1⟩⟩

theorem task_311_1_sound : task_311_1.Sound :=
  Obligation.sound (by decide +kernel)

def task_311_2 : Obligation :=
  .clustered 10 3 ⟨⟨311,0,3,2,1,0,0⟩, ⟨900,933⟩, ⟨1,3⟩, ⟨312,933⟩, ⟨10,3⟩⟩

theorem task_311_2_sound : task_311_2.Sound :=
  Obligation.sound (by decide +kernel)

def task_311_3 : Obligation :=
  .clustered 10 3 ⟨⟨311,0,3,2,1,0,0⟩, ⟨933,1000⟩, ⟨0,1⟩, ⟨934,1000⟩, ⟨1,0⟩⟩

theorem task_311_3_sound : task_311_3.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
