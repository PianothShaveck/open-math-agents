import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_881_5_1 :
    (Obligation.clustered 9 4 (((⟨⟨881,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,7⟩⟩ : Cluster).below 7700).from 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_881_5_2 :
    (Obligation.clustered 9 4 ((⟨⟨881,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,7⟩⟩ : Cluster).from 7700)).Sound :=
  Obligation.sound (by decide +kernel)

def task_881_6 : Obligation :=
  .clustered 9 4 ⟨⟨881,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,7⟩⟩

theorem task_881_6_sound : task_881_6.Sound :=
  Obligation.sound (by decide +kernel)

def task_881_7 : Obligation :=
  .clustered 10 3 ⟨⟨881,0,3,3,1,0,0⟩, ⟨900,1000⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

theorem task_881_7_sound : task_881_7.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
