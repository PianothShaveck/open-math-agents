import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_521_3_1 :
    (Obligation.clustered 9 4 (((⟨⟨521,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).below 6600).from 4900)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_521_3_2 :
    (Obligation.clustered 9 4 (((⟨⟨521,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).from 6600).below 8300)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_521_3_3 :
    (Obligation.clustered 9 4 (((⟨⟨521,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).from 6600).from 8300)).Sound :=
  Obligation.sound (by decide +kernel)

def task_521_4 : Obligation :=
  .clustered 9 4 ⟨⟨521,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,3⟩⟩

theorem task_521_4_sound : task_521_4.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
