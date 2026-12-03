import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_421_0 : Obligation :=
  .clustered 10 3 ⟨⟨421,0,3,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨422,1000⟩, ⟨10,3⟩⟩

theorem task_421_0_sound : task_421_0.Sound :=
  Obligation.sound (by decide +kernel)

def task_421_1 : Obligation :=
  .clustered 9 4 ⟨⟨421,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨3,7⟩, ⟨1324,3334⟩, ⟨5,2⟩⟩

theorem task_421_1_sound : task_421_1.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_421_2_0 :
    (Obligation.clustered 9 4 (((⟨⟨421,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,3⟩⟩ : Cluster).below 7100).below 5000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_421_2_1 :
    (Obligation.clustered 9 4 (((⟨⟨421,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,3⟩⟩ : Cluster).below 7100).from 5000)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
