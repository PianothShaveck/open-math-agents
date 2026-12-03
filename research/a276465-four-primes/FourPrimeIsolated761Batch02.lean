import FourPrimeStart

namespace DivisorDecimalScreen.FourPrimeInterval

set_option maxHeartbeats 0
set_option maxRecDepth 20000

theorem leaf_761_4_0 :
    (Obligation.clustered 9 4 (((⟨⟨761,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩ : Cluster).below 7700).below 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_761_4_1 :
    (Obligation.clustered 9 4 (((⟨⟨761,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩ : Cluster).below 7700).from 5400)).Sound :=
  Obligation.sound (by decide +kernel)

theorem leaf_761_4_2 :
    (Obligation.clustered 9 4 ((⟨⟨761,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨1,3⟩, ⟨3088,10000⟩, ⟨10,9⟩⟩ : Cluster).from 7700)).Sound :=
  Obligation.sound (by decide +kernel)

def task_761_5 : Obligation :=
  .clustered 9 4 ⟨⟨761,0,3,3,1,0,0⟩, ⟨9261,10000⟩, ⟨7,9⟩, ⟨1030,1429⟩, ⟨10,9⟩⟩

theorem task_761_5_sound : task_761_5.Sound :=
  Obligation.sound (by decide +kernel)

end DivisorDecimalScreen.FourPrimeInterval
