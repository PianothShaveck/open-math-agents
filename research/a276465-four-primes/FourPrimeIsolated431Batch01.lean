import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

def task_431_2 : Obligation :=
  .clustered 9 4 ⟨⟨431,0,3,3,1,0,0⟩, ⟨9000,9051⟩, ⟨7,9⟩, ⟨1001,1293⟩, ⟨10,3⟩⟩

theorem task_431_2_sound : task_431_2.Sound :=
  Obligation.sound (by decide +kernel)

def task_431_3 : Obligation :=
  .clustered 9 4 ⟨⟨431,0,3,3,1,0,0⟩, ⟨9051,9261⟩, ⟨3,7⟩, ⟨1294,3087⟩, ⟨5,3⟩⟩

theorem task_431_3_sound : task_431_3.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_431_4_0 :
    (Obligation.clustered 9 4 (((⟨⟨431,0,3,4,1,0,0⟩, ⟨9000,9051⟩, ⟨1,3⟩, ⟨3001,9051⟩, ⟨10,9⟩⟩ : Cluster).below 7000).below 5000)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_431_4_1 :
    (Obligation.clustered 9 4 (((⟨⟨431,0,3,4,1,0,0⟩, ⟨9000,9051⟩, ⟨1,3⟩, ⟨3001,9051⟩, ⟨10,9⟩⟩ : Cluster).below 7000).from 5000)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
