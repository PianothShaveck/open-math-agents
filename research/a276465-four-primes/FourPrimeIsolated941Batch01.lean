import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_941_2 : Obligation :=
  .clustered 9 4 ⟨⟨941,0,3,3,1,0,0⟩, ⟨9410,10000⟩, ⟨7,9⟩, ⟨1046,1429⟩, ⟨10,3⟩⟩

theorem task_941_2_sound : task_941_2.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_941_3_0 :
    (Obligation.clustered 9 4 (((⟨⟨941,0,3,4,1,0,0⟩, ⟨9410,10000⟩, ⟨1,3⟩, ⟨3137,10000⟩, ⟨10,9⟩⟩ : Cluster).below 7700).below 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_941_3_1 :
    (Obligation.clustered 9 4 (((⟨⟨941,0,3,4,1,0,0⟩, ⟨9410,10000⟩, ⟨1,3⟩, ⟨3137,10000⟩, ⟨10,9⟩⟩ : Cluster).below 7700).from 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_941_3_2 :
    (Obligation.clustered 9 4 ((⟨⟨941,0,3,4,1,0,0⟩, ⟨9410,10000⟩, ⟨1,3⟩, ⟨3137,10000⟩, ⟨10,9⟩⟩ : Cluster).from 7700)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
