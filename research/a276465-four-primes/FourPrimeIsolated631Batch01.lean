import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_631_2 : Obligation :=
  .clustered 9 4 ⟨⟨631,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨7,9⟩, ⟨1001,1323⟩, ⟨10,3⟩⟩

theorem task_631_2_sound : task_631_2.Sound :=
  Obligation.sound (by decide +kernel)

def task_631_3 : Obligation :=
  .clustered 9 4 ⟨⟨631,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨3,7⟩, ⟨1324,3334⟩, ⟨5,3⟩⟩

theorem task_631_3_sound : task_631_3.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_631_4_0 :
    (Obligation.clustered 9 4 (((⟨⟨631,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,9⟩⟩ : Cluster).below 7400).below 5200)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_631_4_1 :
    (Obligation.clustered 9 4 (((⟨⟨631,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,9⟩⟩ : Cluster).below 7400).from 5200)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
