import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_131_7_2 :
    (Obligation.clustered 9 4 (((⟨⟨131,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).from 6500).below 8200)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_131_7_3 :
    (Obligation.clustered 9 4 (((⟨⟨131,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).from 6500).from 8200)).Sound :=
  Obligation.sound (by decide +kernel)

def task_131_8 : Obligation :=
  .clustered 9 4 ⟨⟨131,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,3⟩⟩

theorem task_131_8_sound : task_131_8.Sound :=
  Obligation.sound (by decide +kernel)

def task_131_9 : Obligation :=
  .clustered 10 3 ⟨⟨131,0,3,3,1,0,0⟩, ⟨900,917⟩, ⟨1,3⟩, ⟨301,917⟩, ⟨10,7⟩⟩

theorem task_131_9_sound : task_131_9.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
