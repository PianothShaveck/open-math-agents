import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_431_7_1 :
    (Obligation.clustered 9 4 (((⟨⟨431,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).below 7700).from 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_431_7_2 :
    (Obligation.clustered 9 4 ((⟨⟨431,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).from 7700)).Sound :=
  Obligation.sound (by decide +kernel)

def task_431_8 : Obligation :=
  .clustered 9 4 ⟨⟨431,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,3⟩⟩

theorem task_431_8_sound : task_431_8.Sound :=
  Obligation.sound (by decide +kernel)

def task_431_9 : Obligation :=
  .clustered 10 3 ⟨⟨431,0,3,3,1,0,0⟩, ⟨900,1000⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

theorem task_431_9_sound : task_431_9.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
