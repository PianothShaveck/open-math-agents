import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_881_2_2 :
    (Obligation.clustered 9 4 ((⟨⟨881,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,1⟩⟩ : Cluster).from 7700)).Sound :=
  Obligation.sound (by decide +kernel)

def task_881_3 : Obligation :=
  .clustered 9 4 ⟨⟨881,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,1⟩⟩

theorem task_881_3_sound : task_881_3.Sound :=
  Obligation.sound (by decide +kernel)

def task_881_4 : Obligation :=
  .clustered 9 4 ⟨⟨881,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨3,7⟩, ⟨1286,3087⟩, ⟨5,2⟩⟩

theorem task_881_4_sound : task_881_4.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_881_5_0 :
    (Obligation.clustered 9 4 (((⟨⟨881,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,7⟩⟩ : Cluster).below 7700).below 5400)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
