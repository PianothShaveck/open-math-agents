import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_541_0 : Obligation :=
  .clustered 10 3 ⟨⟨541,0,3,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨542,1000⟩, ⟨10,3⟩⟩

theorem task_541_0_sound : task_541_0.Sound :=
  Obligation.sound (by decide +kernel)

def task_541_1 : Obligation :=
  .clustered 9 4 ⟨⟨541,0,3,3,1,0,0⟩, ⟨9000,9261⟩, ⟨3,7⟩, ⟨1286,3087⟩, ⟨5,1⟩⟩

theorem task_541_1_sound : task_541_1.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_541_2_0 :
    (Obligation.clustered 9 4 (((⟨⟨541,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).below 7700).below 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_541_2_1 :
    (Obligation.clustered 9 4 (((⟨⟨541,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).below 7700).from 5400)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
