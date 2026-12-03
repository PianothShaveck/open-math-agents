import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_421_2_2 :
    (Obligation.clustered 9 4 ((⟨⟨421,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨1,3⟩, ⟨3001,9261⟩, ⟨10,3⟩⟩ : Cluster).from 7100)).Sound :=
  Obligation.sound (by decide +kernel)

def task_421_3 : Obligation :=
  .clustered 9 4 ⟨⟨421,0,3,4,1,0,0⟩, ⟨9000,9261⟩, ⟨7,9⟩, ⟨1001,1323⟩, ⟨10,3⟩⟩

theorem task_421_3_sound : task_421_3.Sound :=
  Obligation.sound (by decide +kernel)

def task_421_4 : Obligation :=
  .clustered 9 4 ⟨⟨421,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨3,7⟩, ⟨1324,3334⟩, ⟨5,3⟩⟩

theorem task_421_4_sound : task_421_4.Sound :=
  Obligation.sound (by decide +kernel)

def task_421_5 : Obligation :=
  .clustered 10 3 ⟨⟨421,0,3,3,1,0,0⟩, ⟨900,1000⟩, ⟨0,1⟩, ⟨901,1000⟩, ⟨1,0⟩⟩

theorem task_421_5_sound : task_421_5.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
