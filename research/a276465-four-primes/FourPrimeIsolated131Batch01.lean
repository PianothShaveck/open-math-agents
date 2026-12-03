import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_131_1 : Obligation :=
  .clustered 9 4 ⟨⟨131,0,3,2,1,0,0⟩, ⟨9000,9170⟩, ⟨7,9⟩, ⟨1001,1310⟩, ⟨10,1⟩⟩

theorem task_131_1_sound : task_131_1.Sound :=
  Obligation.sound (by decide +kernel)

def task_131_2 : Obligation :=
  .clustered 10 3 ⟨⟨131,0,3,2,1,0,0⟩, ⟨900,917⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

theorem task_131_2_sound : task_131_2.Sound :=
  Obligation.sound (by decide +kernel)

def task_131_3 : Obligation :=
  .clustered 10 3 ⟨⟨131,0,3,2,1,0,0⟩, ⟨917,1000⟩, ⟨1,3⟩, ⟨306,1000⟩, ⟨10,3⟩⟩

theorem task_131_3_sound : task_131_3.Sound :=
  Obligation.sound (by decide +kernel)

def task_131_4 : Obligation :=
  .clustered 10 3 ⟨⟨131,0,3,2,1,0,0⟩, ⟨917,1000⟩, ⟨7,9⟩, ⟨132,143⟩, ⟨10,3⟩⟩

theorem task_131_4_sound : task_131_4.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
