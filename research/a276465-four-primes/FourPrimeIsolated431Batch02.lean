import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_431_4_2 :
    (Obligation.clustered 9 4 ((⟨⟨431,0,3,4,1,0,0⟩, ⟨9000,9051⟩, ⟨1,3⟩, ⟨3001,9051⟩, ⟨10,9⟩⟩ : Cluster).from 7000)).Sound :=
  Obligation.sound (by decide +kernel)

def task_431_5 : Obligation :=
  .clustered 9 4 ⟨⟨431,0,3,4,1,0,0⟩, ⟨9000,9051⟩, ⟨7,9⟩, ⟨1001,1293⟩, ⟨10,9⟩⟩

theorem task_431_5_sound : task_431_5.Sound :=
  Obligation.sound (by decide +kernel)

def task_431_6 : Obligation :=
  .clustered 9 4 ⟨⟨431,0,3,4,1,0,0⟩, ⟨9051,9261⟩, ⟨3,7⟩, ⟨1294,3087⟩, ⟨5,1⟩⟩

theorem task_431_6_sound : task_431_6.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_431_7_0 :
    (Obligation.clustered 9 4 (((⟨⟨431,0,3,4,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).below 7700).below 5400)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
