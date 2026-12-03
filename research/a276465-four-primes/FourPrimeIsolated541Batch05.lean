import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_541_8_2 :
    (Obligation.clustered 9 4 ((⟨⟨541,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩ : Cluster).from 7700)).Sound :=
  Obligation.sound (by decide +kernel)

def task_541_9 : Obligation :=
  .clustered 9 4 ⟨⟨541,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,9⟩⟩

theorem task_541_9_sound : task_541_9.Sound :=
  Obligation.sound (by decide +kernel)

def task_541_10 : Obligation :=
  .clustered 10 3 ⟨⟨541,0,3,3,1,0,0⟩, ⟨900,1000⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

theorem task_541_10_sound : task_541_10.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
