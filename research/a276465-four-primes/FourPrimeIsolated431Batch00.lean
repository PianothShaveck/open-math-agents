import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_431_0 : Obligation :=
  .clustered 10 3 ⟨⟨431,0,3,2,1,0,0⟩, ⟨900,1000⟩, ⟨1,3⟩, ⟨432,1000⟩, ⟨10,3⟩⟩

theorem task_431_0_sound : task_431_0.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_431_1_0 :
    (Obligation.clustered 9 4 (((⟨⟨431,0,3,3,1,0,0⟩, ⟨9000,9051⟩, ⟨1,3⟩, ⟨3001,9051⟩, ⟨10,3⟩⟩ : Cluster).below 7000).below 5000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_431_1_1 :
    (Obligation.clustered 9 4 (((⟨⟨431,0,3,3,1,0,0⟩, ⟨9000,9051⟩, ⟨1,3⟩, ⟨3001,9051⟩, ⟨10,3⟩⟩ : Cluster).below 7000).from 5000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_431_1_2 :
    (Obligation.clustered 9 4 ((⟨⟨431,0,3,3,1,0,0⟩, ⟨9000,9051⟩, ⟨1,3⟩, ⟨3001,9051⟩, ⟨10,3⟩⟩ : Cluster).from 7000)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
