import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_541_2_2 :
    (Obligation.clustered 9 4 ((⟨⟨541,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,3⟩⟩ : Cluster).from 7700)).Sound :=
  Obligation.sound (by decide +kernel)

def task_541_3 : Obligation :=
  .clustered 9 4 ⟨⟨541,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,3⟩⟩

theorem task_541_3_sound : task_541_3.Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_541_4_0 :
    (Obligation.clustered 8 5 ((((⟨⟨541,0,3,4,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,3⟩⟩ : Cluster).below 23500).below 20000).below 16500)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_541_4_1 :
    (Obligation.clustered 8 5 ((((⟨⟨541,0,3,4,1,0,0⟩, ⟨90000,92610⟩, ⟨3,7⟩, ⟨12858,30870⟩, ⟨5,3⟩⟩ : Cluster).below 23500).below 20000).from 16500)).Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
