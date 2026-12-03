import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_631_0 : Obligation :=
  .clustered 10 3 ⟨⟨631,0,3,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨632,1000⟩, ⟨10,3⟩⟩

theorem task_631_0_sound : task_631_0.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_631_1_0 :
    (Obligation.clustered 9 4 (((⟨⟨631,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,3⟩⟩ : Cluster).below 7400).below 5200)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_631_1_1 :
    (Obligation.clustered 9 4 (((⟨⟨631,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,3⟩⟩ : Cluster).below 7400).from 5200)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_631_1_2 :
    (Obligation.clustered 9 4 ((⟨⟨631,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,3⟩⟩ : Cluster).from 7400)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
