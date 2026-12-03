import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_631_4_2 :
    (Obligation.clustered 9 4 ((⟨⟨631,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,9⟩⟩ : Cluster).from 7400)).Sound :=
  Obligation.sound (by decide +kernel)

def task_631_5 : Obligation :=
  .clustered 9 4 ⟨⟨631,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨7,9⟩, ⟨1001,1323⟩, ⟨10,9⟩⟩

theorem task_631_5_sound : task_631_5.Sound :=
  Obligation.sound (by decide +kernel)

def task_631_6 : Obligation :=
  .clustered 9 4 ⟨⟨631,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨3,7⟩, ⟨1324,3334⟩, ⟨5,1⟩⟩

theorem task_631_6_sound : task_631_6.Sound :=
  Obligation.sound (by decide +kernel)

def task_631_7 : Obligation :=
  .clustered 10 3 ⟨⟨631,0,3,3,1,0,0⟩, ⟨900,1000⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

theorem task_631_7_sound : task_631_7.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
